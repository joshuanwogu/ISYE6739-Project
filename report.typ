#set document(
  title: "Pandemic Flu Spread in an Elementary School Classroom",
  author: ("Pranad Muttoju", "Joshua K. Nwogu"),
)

#set page(
  paper: "us-letter",
  margin: 1in,
)

#set text(
  font: "New Computer Modern",
  size: 11pt,
)

#set par(justify: true, leading: 0.65em)

#align(center)[
  #text(size: 20pt, weight: "bold")[
    Pandemic Flu Spread in an Elementary School Classroom
  ]

  #v(1em)
  ISYE 6739 Course Project, Fall 2026

  #v(0.5em)
  Pranad Muttoju and Joshua K. Nwogu

  #v(0.5em)
  16 December 2026
]

#v(2em)

= Abstract
For this project, we study how flu spreads through a classroom of 21 elementary school kids. Out of these 21, Tommy arrives sick on Day 1. Each day after, every contact between a contagious kid and healthy kid is an independent Bernoulli trial with infection probability of p = 0.02. Each infected kid is contagious for 3 days starting the day after he/she is infected. Using methods from ISYE 6739 at Georgia Institute of Technology, this report shows that the number of kids Tommy infects on Day 1 follows a Bin(20, 0.02) distribution with a mean on 0.4. That the expected number of kids will be infected by the end of Day 2 is 1.937, including Tommy. Furthermore, this report dives into a simulation of 100,000 classrooms like Tommy's in Python. On average about 5.9 of the 21 kids are infected and the epidemic would last just over a week, about 8.2 days. In the simulations, Tommy infects nobody in about 30% of classrooms, meaning the epidemic ends after Day 3. Using confidence intervals, t-tests, a chi-square goodness-of-fit test, and a proportion test, scenarios were tested by lengthening the contagious period to 4 or 5 days raises the outbreak to 9.8 or 13.4 kids, and p was raised to 0.05 making contagious kids rise to 18.75 kids. That is more than half the classroom.

= Background and Description of the Problem
The Flu spreads quickly among young children who share a classroom every day. This project models that spread with a probability model where there is one sick child, twenty healthy classmates, and a fixed daily chance of passing that flu along. This appears as a simple model, but even this model raises questions: how many children will get sick, how quickly, and how long will this outbreak last? 

== Problem Statement
In a classroom of 21 elementary school kids, 20 of them are healthy and susceptible to the flu on Day 1. Tommy, the 21st kid, arrives sick. Based on the project statement, the following assumptions were made:

- Tommy and every infected classmate come to school every day and Tommy is contagious on Days 1, 2, and 3. 
- On each day, each contagious kid infects each healthy kid with a probability of p = 0.02, and all the kids and days are independent. This results in every contagious kid, healthy kid, day combination is treated as an i.i.d. Bern(p) trial. 
- A kid infected on day t is contagious for 3 days starting the next day (days $t+1, t+2$, and $t+3$). After that, the kid recovers and is no longer susceptible to being infected. Flu infection produces protective antibodies that decline only gradually, over the course of a year @cdc_qa, much longer than any outbreak in our model because a kid would develop the natural antibodies to fight it @cdc_spread. 

- For part C, Tommy is counted in with the expected number of kids that are infected by Day 2. 

- For part D, “infected by Day i” represents everyone infected by the end of Day i, and Tommy is counted. The duration, D, of the epidemic is the last day on which any kid is contagious. 

 

The problem asks four questions: 
1. *Part A*: What is the distribution of the number of kids Tommy infects on Day 1? 
2. *Part B*: What is the expected number of kids that Tommy infects on Day 1? 
3. *Part C*:What is the expected number of kids that are infected by Day 2?
4. *Part D*: By simulation, what are the (estimated) expected numbers of kids that are infected by Day i? As well as a histogram of how long the epidemic lasts. 

== Literature Review
First, the CDC reports that people with flu are most contagious during the first three days of their illness @cdc_spread. This supports the project statement that each infected kid is contagious for 3 days. The CDC also points out how younger children tend to hold a longer contagious period because of a weaker immune system. That is why in the scenarios section, it tests 4-day and 5-day periods to bring a more realistic lens to how far the flu spreads in an elementary classroom. On an important note, the CDC reports that how protective antibodies are developed in a person after a flu infection. The chances of getting infected again decline gradually over the course of a year @cdc_qa. The simulated results in model end within a month; therefore, this supports the assumption that a kid who has recovered cannot be infected again in our experiment during the same outbreak. Cauchemez studied 21 years of flu reports and found that flu transmission to children dropped by about 20% during the holidays. This supports the focus on the classroom. When kids are in school together every day, they have far more chances to infect one another @cauchemez2008. Mossong found that school-age children have more daily contacts than adults and mix mostly with other children their own age @mossong2008. This fits the assumption of kids coming to school every day and that each contagious kid has the same chance p of infecting each healthy classmate. All methods of probability and statistics come from the ISyE 6739 course notes taught by Professor David Goldsman @goldsman.  

== Organisation of the Report
The results section answers parts a, b and c and describes the simulation results for part (d). The next section checks the simulation against exact results with hypothesis tests. The scenarios section studies three alternative scenarios of a 4-day period, 5-day period, and a value p = 0.05. The conclusion summarizes the findings leading to the appendix with the python notebook explaining how to run the Python code. 

= Results
The exact answers to parts (a) - (c), then the simulation results for part (d). 

We introduce $q = 1 - p = 0.98$ for the probability that a single contact does not spread the flu. 

== Part (a): Distribution of Day-1 Infections Caused by Tommy

On Day 1, only Tommy is contagious so each of the 20 kids get one Bern(0.02) trial. These trials are independent. Let $X_1$ be the number of kids Tommy infects on day 1, and $k$ be a number of kids between 0 and 20. A sum of i.i.d. Bern(p) trials has a binomial distribution.  

$
X_1 ~ "Bin"(20, 0.02)
$

Therefore,

$
P(X_1 = k) = binom(20, k) (0.02)^k (0.98)^(20-k), k = 0,1, ... 20
$

Table 1 shown below lists the first few probabilities. Two-thirds of the time, Tommy does not infect anybody on Day 1. By this, it is unlikely we would infect more than two kids in a day. Moreover, the likelihood of Tommy infecting three kids is actually lower than the infection rate of p = 0.02.  

// Table 1: Day-1 infection probabilities

#figure(
  table(
    columns: 2,
    align: center,
    [*k*], [*$P(X_1 = k)$*],
    [0], [0.6676], 
    [1], [0.2725],
    [2], [0.0528],
    [3], [0.0065],
    [4], [0.0006]
  ), 
  caption: [Distribution of the number of kids Tommy infects on Day 1.]
)

== Part (b): Expected Day-1 Infections Caused by Tommy
The mean of a $"Bin"(n,p)$ random variable is $"np"$: 

$
E[X_1] equiv 20 times 0.02 = 0.4
$

Its variance is $"npq"$:
$
"Var"(X_1) equiv 20 times 0.02 times 0.98 = 0.392
$

Including Tommy, the expected number of kids infected by the end of Day 1 is 1 + 0.4 = 1.4. 

== Part (c): Expected Number Infected by Day 2
Let $X_2$ be introduced as the number of new infections on Day 2. $X_2$ depends on $X_1$.  

Suppose $X_1 = k$. On Day 2, Tommy and $k$ kids from Day 1 are contagious and $20 - k$ kids are still healthy. Since kids and days are independent, a healthy kid stays healthy only if all the contagious kids fail to infect the child. As all interactions are independent, this means that every healthy child has a $q^(k+1)$ probability of remaining healthy by the end of the day. By complement rule, the kid is infected with a probability of $1 - q^(k+1)$. The $20 - k$ healthy kids are independent as stated earlier, so the conditional distribution of $X_2$ given $X_1 = k$ is remains a Binomial distribution, and its expectation remains $"np"$ @goldsman. Therefore,  

$
E[X_2 | X_1 = k] = (20-k)(1-0.98^{k+1})
$

Using double expectation @goldsman, we know that 

$
E[X_2] equiv E[E[X_2 | X_1 = k]] = E[(20-k)(1-0.98^{k+1})]
$

Using the Law of the Unconscious Statistician @goldsman — $E[h(X)] = sum_(X) h(x)times f(x)$,

$
E[X_2] = sum_(k=0)^20
underbrace((20 - k)(1 - 0.98^(k+1)), "h(k)")
underbrace(binom(20, k) (0.02)^k (0.98)^(20-k), P(X_1 = k))
approx 0.5375
$

The first few terms do almost all the work: 
- $k=0$ contributes $0.6676 times 20 times 0.02 = 0.2671$, 
- $k=1$ contributes $0.2725 times 19 times 0.0396 = 0.2050$
- $k=2$ contributes $0.0528 times 18 times 0.0588 = 0.0559$. 

Therefore, the number of kids infected by the end of day 2 (— )or at the start of day 3) is 

$
I_3 equiv X_2 + I_2 = 0.0.5375 + 1.4 = 1.9375
$

== Part (d): Simulation

=== Method
The classroom is simulated in Python. We used NumPy to store the the information of the 21 kids, encoding their health status encoded using 0 = healthy, 1 = sick, and 2 = recovered. The count of contagious days left is also tracked with each kid. Tommy starts sick with 3 days and each simulated day follows this method: 

- Count number of kids who are contagious today, k. If k = 0, then the epidemic is over. 
- Each healthy kid as a $U ~ "Unif"(0,1)$ drawn and becomes infected if $U < 1 - (1-p)^k$. This expression represents the probability that at least one of the k independent Bern(p) succeeds. All are independent, so it is equivalent to flipping a coin separately. 
- Random variables from Unif(0,1) are generated @goldsman.  
- Each contagious kid loses one day
- A kid who reaches 0 days becomes recovered (status = 2) and can not be infected again because they are no longer susceptible to the flu @cdc_spread. 

Newly infected kids get 3 contagious days, starting the next day. 

The simulation ran with n = 100,000 independent classrooms with a random seed 6739 (shout-out to the course number). For each classroom, we record $C_i$, the number of kids infected by the end of Day i (Tommy included), and duration D. Using 95% confidence intervals for a normal mean with unknown variance @goldsman:

$ mu in overline(X) plus.minus t_(alpha/2, n-1) sqrt(S^2 / n) $

$alpha = 0.05$, so $t_(alpha\/2, n-1) equiv t_(0.025, n-1) approx 1.96$ for
$n = "100,000"$. With $n$ being 100,000, the central limit theorem makes
$overline(X)$ approximately normal even though $C_i$ is a whole-number count.

=== Expected Number Infected by Day i

From the simulation, @table-estimates and @fig:expected-infections show the estimated expected number of kids infected by each day. The fastest rate is between Days 2 and 6 levelling off at about 5.91 kids by Day 20. The 95% confidence interval being around ±0.03 wide shows the precision about the average. That is due to the high n value where the precision grows with 
$sqrt(n)$. The simulation shows Day 1 = 1.4 and Day 2 = 1.937, which matches the exact answers in part (b) and part (c). 

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: center,
    table.header([*Day $i$*], [*Estimated $E[C_i]$*], [*95% Confidence Interval*]),
    [1],  [1.401], [[1.397, 1.405]],
    [2],  [1.937], [[1.931, 1.944]],
    [3],  [2.643], [[2.632, 2.653]],
    [4],  [3.182], [[3.168, 3.196]],
    [5],  [3.723], [[3.705, 3.740]],
    [6],  [4.216], [[4.195, 4.236]],
    [8],  [4.944], [[4.919, 4.969]],
    [10], [5.406], [[5.377, 5.434]],
    [20], [5.908], [[5.876, 5.941]],
    [30], [5.915], [[5.882, 5.947]],
  ),
  caption: [Estimated $E[C_i]$ with 95% confidence intervals],
) <table-estimates>


#figure(
  image("images/figure1.png", width: 95%),
  caption: [Expected number of kids infected by Day i over 100,000 simulations.]
) <fig:expected-infections>

@fig:daily-sick presents a different view of the same simulation, where the average number of sick kids on a given day are shown. It peaks at 1.9 on Day 3 and gradually falls to near zero by Day 20 as kids recover. 

#figure(
  image("images/figure2.png", width: 85%),
  caption: [Average number of kids sick on each day.]
) <fig:daily-sick>

=== How Long the Epidemic Lasts

@fig:epidemic-duration displays a histogram of the epidemic's duration D over the $n=100,000$ simulations. The mean duration is 8.20 days (95% CI [8.16, 8.23]), the median is 7 days, and the longest epidemic in 100,000 runs lasted 33 days. The tallest bar is at D = 3 in 29.85% of classrooms with a 95% CI of [29.57%, 30.14%]. This means Tommy infected nobody in three consecutive days, which matches the exact value $((0.98)^20)^3 approx 29.76%$. Using this logic, we can represent D as the day of the last new infection plus 3. As such, the bars at 4, 5 and 6 days are outbreaks whose last infection happened on Day 1, 2 or 3 (all while Tommy was still contagious). Beyond that the distribution has a long right tail. This tail indicates about a third of epidemics last longer than 10 days. For each duration, the indicator that a classroom has D = d is a Bern(p) trial, so we estimate $p = P(D = d)$ with the approximate two-sided Bernoulli-proportion confidence interval @goldsman. 

#figure(
  image("images/figure3.png", width: 85%),
  caption: [Histogram of the epidemic's duration over 100,000 simulated classrooms.]
) <fig:epidemic-duration>

= Checking the Simulation Against the Exact Results

Using a significance level of $alpha$ = 0.05 @goldsman, the exact results from parts a, b, and c were tested against this simulation. @table-tests summarizes those findings. Three equations were used, a normal mean test, a chi-squared goodness-of-fit test, and a Bernoulli proportion test of $H_0$.  
// Table 3: Hypothesis tests

Hypothesis tests are conducted. We reject $H_0$ if
$abs(T_0) > t_(alpha\/2, n-1) = t_(0.025, n-1) approx 1.96$. We reject $H_0$ if
$chi_0^2 > chi_(alpha, k-1-s)^2 = chi_(0.05, 2)^2 = 5.99$. Lastly, we reject
$H_0$ if $abs(Z_0) > z_(alpha\/2) = 1.96$.

#figure(
  table(
    columns: (1fr, 1fr, 1fr, 1fr),
    align: center,
    table.header([*Test*], [*Simulated vs. exact*], [*Statistic*], [*Decision*]),
    [T-test, Day 1 mean], [1.4013 vs. 1.4], [$T_0 = 0.64$], [Fail to Reject $H_0$],
    [T-test, Day 2 mean], [1.9374 vs. 1.9375], [$T_0 = -0.01$], [Fail to Reject $H_0$],
    [Chi-squared goodness-of-fit against the Bin(20, 0.02)], [$k = 3$], [$chi_0^2 = 1.14$ vs. 5.99], [Fail to Reject $H_0$],
    [Proportion, p(no spread)], [0.2985 vs. 0.2976], [$Z_0 = 0.68$], [Fail to Reject $H_0$],
  ),
  caption: [Hypothesis tests comparing simulation to exact results from parts a, b, and c with $alpha = 0.05$.],
) <table-tests>

= Scenarios: Longer Contagious Periods and Higher Transmission

In this section, the following scenarios are tested: 
- Baseline. This is considered as the original problem with p = 0.02 and 3 days being contagious.
- 4-day and 5-day periods. This is the same p-value of 0.02 but the days a kid is contagious is longer since the CDC reports children may stay contagious longer than adults @cdc_spread. 
- The transmission p = 0.05. At a higher transmission rate and still contagious for 3 days, the chances it spread each contact is more than double now.  
  
To solve, each scenario (X) is compared with baseline (Y) using a two-sample normal means test with unknown, unequal variances @goldsman. This means the test statistic used is 

// Table 4: Scenario comparison

$ T_0^* equiv (overline(X) - overline(Y)) / sqrt(S_x^2 / n + S_y^2 / m) approx t(nu) $

$nu$ is the approximate degrees of freedom @goldsman. $H_0$ is rejected if
$abs(T_0^*) > t_(alpha\/2, nu)$. @tab-outbreak and @fig:scenario-comparison below show the results with a 95% confidence interval.

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: center,
    table.header([*Scenario*], [*Mean infected in total*], [*Mean duration*]),
    [Baseline],     [$5.92 plus.minus 0.03$],  [$8.20 plus.minus 0.03$],
    [4-day period], [$9.77 plus.minus 0.04$],  [$13.33 plus.minus 0.04$],
    [5-day period], [$13.44 plus.minus 0.04$], [$18.10 plus.minus 0.05$],
    [$p = 0.05$],   [$18.75 plus.minus 0.03$], [$11.32 plus.minus 0.02$],
  ),
  caption: [Outbreak size and outbreak duration under each scenario of 100,000 simulations.],
) <tab-outbreak>

#figure(
  image("images/figure4.png", width: 95%),
  caption: [Mean outbreak size and duration for each scenario.]
) <fig:scenario-comparison>

 The $|"T0*"|$ has a huge range higher than the critical value of 1.96. Every scenario in that case differ significantly from the baseline in size and duration. The reason for that is n being so large at 100,000, so the sizes of the difference matter more than the test themselves.  

From these scenario runs, we can concluded that are: 
- Each contagious day added on, adds about 4 sick kids and 5 more days to the outbreak. 
- With p = 0.05, almost the entire class gets sick. 19/21 get sick to be exact, but the outbreak ends in about 11 days. This is much sooner than the extra days scenarios and it lines up with the CDC statement @cdc_qa. The flu spreads so fast infecting almost every kid in the classroom early that there is nobody to infect in the class after certain period because they developed resistance to the flu @cdc_qa.  

= Conclusion

This project modeled the spread of flu through a classroom of 21 elementary school kids, where Tommy arrives sick on Day 1, each contagious kid infects each healthy kid with probability $p = 0.02$ per day, and every infected kid is contagious for 3 days.

The exact results from probability theory were as follows. The number of kids Tommy infects on Day 1 follows a $"Bin"(20, 0.02)$ distribution with mean $0.4$ and variance $0.392$. Using double expectation, the expected number of kids infected by the end of Day 2, counting Tommy, is $1.937$.

The simulation of 100,000 classrooms extended these results. On average about 5.9 of the 21 kids are infected, and the expected count levels off by about Day 20. The epidemic lasts 8.20 days on average (median 7), with a long right tail reaching 33 days. In about 30% of classrooms, Tommy infects nobody in his three contagious days and the epidemic ends at Day 3, which matches the exact value of $((0.98)^20)^3 approx 29.76%$. The simulation agreed with the exact answers: the t-tests, the chi-squared goodness-of-fit test, and the proportion test all failed to reject $H_0$ at $alpha = 0.05$.

The scenarios show how sensitive the outbreak is to its assumptions. Each extra contagious day adds roughly 4 infected kids and 5 days of duration, with means of 9.77 and 13.44 kids for the 4-day and 5-day periods. Raising $p$ to $0.05$ infects about 18.75 of 21 kids, yet the outbreak is shorter (11.32 days) because almost everyone is infected and recovers early, leaving no one to infect. All scenario differences were statistically significant, but with $n = 100,000$ the size of the difference matters more than the p-value.

The model is deliberately simple. It assumes constant $p$, independent contacts, perfect attendance, and no reinfection. Real classrooms have absences, uneven contact patterns, and interventions such as keeping sick kids home, and these would likely reduce the outbreak sizes reported here.

#bibliography("references.bib", style: "ieee")

= Appendix

The Python code used to produce every simulation result, table, and figure in this report is provided in the accompanying Jupyter notebook, `simulation.ipynb`, submitted alongside this report.

To reproduce the results, run the notebook top to bottom with Python 3.12 and the `numpy`, `scipy`, and `matplotlib` packages installed. All simulations use the random seed 6739, so the numbers in this report will be reproduced exactly. Exact package versions are listed in `requirements.txt`.