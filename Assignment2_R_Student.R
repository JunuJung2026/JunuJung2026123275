# 통계학입문 과제 2 — 단측 Z-가설검정 (R 학생용)
# 이름: 정준우 학번: 2026123275
# 목표: Z-검정, 임계값, p-value, if/else 판단, 기각역 그래프를 작성함
# base R만 사용함

# [상황] 음료의 공칭 평균 용량은 500mL임.
# 36개 표본의 평균은 496mL이며, 모표준편차는 12mL로 알려져 있음.
# 실제 평균이 500mL보다 작은지 유의수준 5%에서 검정함.

# 문제 1. 가설을 작성할 것
# H0: mu = 500 (실제 평균 용량은 500mL이다)
# H1: mu < 500 (실제 평균 용량은 500mL보다 작다)

mu_0 <- 500
x_bar <- 496
sigma <- 12
n <- 36
alpha <- 0.05

# 문제 2. 표준오차를 구할 것: sigma / sqrt(n)
standard_error = sigma / np.sqrt(n)  # TODO

# 문제 3. Z-검정통계량을 구할 것
z_stat = (x_bar - mu_0) / standard_error          # TODO

# 문제 4. 왼쪽 단측검정의 임계값을 구할 것
# qnorm(alpha)는 왼쪽 누적확률이 alpha인 지점을 반환함
critical_z = stats.norm.ppf(alpha)      # TODO

# 문제 5. p-value를 계산할 것
# pnorm(z_stat)는 P(Z <= z_stat)를 반환함
p_value = stats.norm.cdf(z_stat)         # TODO

cat('2. 표준오차:', standard_error, '\n')
cat('3. Z-검정통계량:', z_stat, '\n')
cat('4. 임계값:', critical_z, '\n')
cat('5. p-value:', p_value, '\n')

# 문제 6. if/else를 사용하여 귀무가설 기각 여부를 출력할 것
if (!is.na(p_value)) {
  if (p_value < alpha) {
    cat('귀무가설을 기각함\n')
  } else {
    cat('귀무가설을 기각하지 못함\n')
  }
}

# 문제 7. 표준정규분포 그래프에 왼쪽 기각역과 수직선을 표시할 것
if z_stat is not None and critical_z is not None:
    x = np.linspace(-4, 4, 500)
    y = stats.norm.pdf(x)
    plt.plot(x, y, label='Standard normal density')
    rejection_x = x[x <= critical_z]
    rejection_y = stats.norm.pdf(rejection_x)
    # TODO: 아래 줄을 완성하여 왼쪽 기각역을 음영 처리할 것
    plt.fill_between(rejection_x, rejection_y, alpha=0.3, label='Rejection region')
    # TODO: 임계값과 검정통계량에 각각 수직선을 그릴 것
    plt.axvline(critical_z, linestyle='--', label='Critical Z')
    plt.axvline(z_stat, linestyle=':', label='Observed Z')
    plt.title('Left-tailed Z test (alpha = 0.05)')
    plt.xlabel('Z')
    plt.ylabel('Density')
    plt.legend()
    plt.grid(alpha=0.3)
    plt.show()

# 문제 8. 검정 결과를 일상적인 언어로 2~3문장 작성할 것
# 답: 36개의 음료 표본을 분석한 결과 p-value가 약 0.0228로 유의수준 0.05보다 작으므로 귀무가설을 기각합니다. 
#     이는 실제 평균 용량이 500mL일 때 우연히 표본평균이 496mL 이하로 나올 가능성이 약 2.3%에 불과할 만큼 매우 낮다는 뜻입니다. 
#     따라서 이 음료의 실제 평균 용량은 표기된 500mL보다 적다고 결론 내릴 수 있습니다.
