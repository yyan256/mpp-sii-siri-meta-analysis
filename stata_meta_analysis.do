/* MPP Meta 定量合并 Stata 复现脚本
   与 Python 结果一一对应（DL 随机效应）
   需要：ssc install metan */
clear all

* ===== 线1 SII-SMD =====
input sid str12 n1 n2 g se
"GuoX_2025" 103 151 1.337797 0.140905
"WangS_2024" 78 226 2.088052 0.156257
"HongP_2026" 196 690 0.474947 0.081723
"FengM_2026" 44 88 0.773795 0.190680
"WangP_2026" 105 202 0.186351 0.120544
"WangYJ_2025" 104 104 0.443755 0.140371
"ChenJL_2025" 57 235 0.528297 0.149255
"GuoZF_2025" 512 1180 -0.256222 0.053104
end
metan g se, random byfxlab(`sid') label(namevar=sid) effect(Hedges g) null(0) ///
    title("SII SMD: severe vs non-severe MPP")
* 敏感性：剔除 GuoZF_2025
metan g se if sid != "GuoZF_2025", random effect(Hedges g) null(0)

* ===== 线2 SII-AUC（logit）=====
clear
input sid str12 ncase ncontrol auc logit_auc se_logit
"GuoX_2025" 103 151 0.883 2.021151 0.199376
"WangS_2024" 78 226 0.94 2.751535 0.243192
"ChenW_2026" 50 50 0.918 2.415478 0.435395
"HongP_2026" 196 690 0.599 0.401300 0.097014
"ZhuoY_2026" 84 67 0.87 1.900959 0.256283
"MaXY_2026" 85 185 0.865 1.857455 0.195493
"FengM_2026" 44 88 0.676 0.735450 0.234445
"WangYJ_2025" 104 104 0.615 0.468379 0.163970
end
metan logit_auc se_logit, random effect(logit AUC) null(0)
* 回变换：pooled logit -> AUC = exp(x)/(1+exp(x))

* ===== 线3 SII-per-unit OR =====
clear
input sid str12 lnor se
"GuoX_2025" 0.005982 0.002283
"WangS_2024" 0.005982 0.001014
"ChenW_2026" 0.012916 0.003275
"HongP_2026" 0.001000 0.000304
"MaXY_2026" 0.002996 0.000509
"ZhuoY_2026" 0.005982 0.109066
"GuoZF_2025" -0.010050 0.003054
"FengM_2026" -0.001001 0.000511
end
metan lnor se, random effect(log OR) null(0)
* 敏感性：剔除 GuoZF_2025 与 FengM_2026（方向异常）
metan lnor se if sid != "GuoZF_2025" & sid != "FengM_2026", random effect(log OR) null(0)

* ===== SIRI 线 =====
clear
input sid str12 lnor se
"WangS_2024" 0.641854 0.155753
"SongH_2025" 0.732368 0.128954
"MaXY_2026" 0.507420 0.182149
"GuoX_2025" 0.199670 0.694457
end
metan lnor se, random effect(log OR) null(0)

clear
input sid str12 logit_auc se_logit
"WangS_2024" 2.021151 0.191954
"SongH_2025" 1.543687 0.278800
"ZhuoY_2026" 2.277543 0.300090
"MaXY_2026" 1.742466 0.190433
end
metan logit_auc se_logit, random effect(logit AUC) null(0)
