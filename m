From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.2.2 -> 6.2.3
Date: Tue, 05 Nov 2024 16:21:47 +0000
Message-ID: <353866.patch.2a55a31be3c1@nixpkgs.nixlore.dev>
In-Reply-To: <353866@nixpkgs.nixlore.dev>
References: <353866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353866/commits/2a55a31be3c1ef661f804aa89537a876f3c3738a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 396 ++++++++++++-------------
 1 file changed, 198 insertions(+), 198 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index f77f6653b336..13f3379e4ced 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,332 +1,332 @@
 {
   "bluedevil": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/bluedevil-6.2.2.tar.xz",
-    "hash": "sha256-0qMvgE6tLgTMJdyQ9nwlwVhRLFDUNLp+tvlql0zEyEk="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/bluedevil-6.2.3.tar.xz",
+    "hash": "sha256-gEC21kiD8wDksAm6ZiRDy0a36iaupxJ7ciNq56Pxkbs="
   },
   "breeze": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/breeze-6.2.2.tar.xz",
-    "hash": "sha256-nwdWjVQ1E7mEhwgX092iUs8VJPEWF70xOKcdK/ZYllw="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/breeze-6.2.3.tar.xz",
+    "hash": "sha256-UIzt2XlqS7LjwRWi9VZxnW5iYDIGRjR2OXkpUE+hGqQ="
   },
   "breeze-grub": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/breeze-grub-6.2.2.tar.xz",
-    "hash": "sha256-LrLd0q2RFBkI8RNNuCLLLk15nYMEGtdx664NCgYaqjA="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/breeze-grub-6.2.3.tar.xz",
+    "hash": "sha256-n+Iw30bEqVEnlboP1l7z0ygee2owmWdqY4s20YGVRLE="
   },
   "breeze-gtk": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/breeze-gtk-6.2.2.tar.xz",
-    "hash": "sha256-fMI0lLRQ0ZeahuH1YQzaXnmOJOF06CCiUTEBTHjLJKE="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/breeze-gtk-6.2.3.tar.xz",
+    "hash": "sha256-PFmy9gWbZmHvH+t05ZrTBbrTkdaSsw19Ox4NkcQSxqE="
   },
   "breeze-plymouth": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/breeze-plymouth-6.2.2.tar.xz",
-    "hash": "sha256-uWNdgObKazysk4jPbNhbQZJZX0AnRCvrbKuuFRByY1I="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/breeze-plymouth-6.2.3.tar.xz",
+    "hash": "sha256-hRaoLZYQR0am8zmPPx8VsCkVxEbuG/10Tj9wu82lFiI="
   },
   "discover": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/discover-6.2.2.tar.xz",
-    "hash": "sha256-1P76+qm1uYAFIiopjPy34+HImCDQ74wCVA4aghCNWq4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/discover-6.2.3.tar.xz",
+    "hash": "sha256-bfLedenei/y6Va7noc64278PqzsBilkYP7yvurL7Iso="
   },
   "drkonqi": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/drkonqi-6.2.2.tar.xz",
-    "hash": "sha256-YBZQ1R4XgH+QbTEKY0ax+Pgr6chJwkWBdSgXdxjw03k="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/drkonqi-6.2.3.tar.xz",
+    "hash": "sha256-3BTgxUiF6An59uKCUyrqFX+Qo39CjVTy9ws3WaONJeY="
   },
   "flatpak-kcm": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/flatpak-kcm-6.2.2.tar.xz",
-    "hash": "sha256-hLMbgFjV3j8W12aYvFN1UKxMN2Qi79c8AlfvfvnstJU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/flatpak-kcm-6.2.3.tar.xz",
+    "hash": "sha256-bFR+SoX2t4t2KuYNWekZiwFO3w3+wdozW8tiN/z3hrc="
   },
   "kactivitymanagerd": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kactivitymanagerd-6.2.2.tar.xz",
-    "hash": "sha256-8lCgQowfkB4Uw3Wa2+EfGycIwIiWYDessgMWXUAKLOE="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kactivitymanagerd-6.2.3.tar.xz",
+    "hash": "sha256-Sr769igaR1VTJ2kucSCqY1MlzCCuhofOues647AtDYI="
   },
   "kde-cli-tools": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kde-cli-tools-6.2.2.tar.xz",
-    "hash": "sha256-gWSpt+ok1kxZOaUK0D1hMkExfqZWtSu7AK/WU/FEMGw="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kde-cli-tools-6.2.3.tar.xz",
+    "hash": "sha256-TFffe8/SHmnFaF1yezqi5Ci9/uG5kB6PHYeiFdEm8vM="
   },
   "kdecoration": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kdecoration-6.2.2.tar.xz",
-    "hash": "sha256-t/hhoY4q9jipyF8S4YMGwFefi8HwnspsNDNfWN0se5A="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kdecoration-6.2.3.tar.xz",
+    "hash": "sha256-SWN3JuDDR2dPKgJIQI5MXrN7XjX5nhE0O3M4uMNYwGM="
   },
   "kde-gtk-config": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kde-gtk-config-6.2.2.tar.xz",
-    "hash": "sha256-uon7E143+qFUSpvimhDCpAAp39U69M6zQyicamk2UGY="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kde-gtk-config-6.2.3.tar.xz",
+    "hash": "sha256-LpiFDJiJw6jsd2ebiHMwWeorGC6lbIK3BxO2Zz7ljL4="
   },
   "kdeplasma-addons": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kdeplasma-addons-6.2.2.tar.xz",
-    "hash": "sha256-YhfbbWkGC7tvBP9MqChEgfilUyvwnXKBLPo+veoBH2w="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kdeplasma-addons-6.2.3.tar.xz",
+    "hash": "sha256-fG/qKMQHxnz2dGA4T0cgFN20dpQGPEWgju/9P8Ox8Pk="
   },
   "kgamma": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kgamma-6.2.2.tar.xz",
-    "hash": "sha256-NFIpiLp0Rea/GqeurUGf9UtuGvzNNKyKlRlBarahDc4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kgamma-6.2.3.tar.xz",
+    "hash": "sha256-1afemiTvMQXT87HrIIMg5Ip8D1dVKxb8FuaHGmMJOgQ="
   },
   "kglobalacceld": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kglobalacceld-6.2.2.tar.xz",
-    "hash": "sha256-TMREScRF1e8lHNCgbhhICkt4D+yv08bF+6dYpW9+zmw="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kglobalacceld-6.2.3.tar.xz",
+    "hash": "sha256-2ey5OT8arFqnR6JBimjfevOm/uDZt1azqbTJfTq23qg="
   },
   "kinfocenter": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kinfocenter-6.2.2.tar.xz",
-    "hash": "sha256-QNU669MdJarDrOYBuyIil71T0rcfUQy/jqxLpZkrVHc="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kinfocenter-6.2.3.tar.xz",
+    "hash": "sha256-iX7RKqxUv5zNw966VJAJ3Ug6sRF4OaOC6/AioemszKA="
   },
   "kmenuedit": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kmenuedit-6.2.2.tar.xz",
-    "hash": "sha256-46AhY5rISrYq8qWfhtpRibge2semboy0A8ndJ19S49E="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kmenuedit-6.2.3.tar.xz",
+    "hash": "sha256-GvvsMPW8q/oHlzmlwGuR4OTsr/uh1pUpaauo9EuiDEk="
   },
   "kpipewire": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kpipewire-6.2.2.tar.xz",
-    "hash": "sha256-Einbl0R8wH5i5KHMPHxeW07djBcu4bki/Se1isN4QlU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kpipewire-6.2.3.tar.xz",
+    "hash": "sha256-u0c/FbTU9ZR5y7q6bveB2bxIgTuXw17fs5gtCsjwMPc="
   },
   "krdp": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/krdp-6.2.2.tar.xz",
-    "hash": "sha256-BTlishksVJliNIvNAcKshO9Plk3K+htPbWc1thChynI="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/krdp-6.2.3.tar.xz",
+    "hash": "sha256-EffDMZqetNm2s9VN2L605ozIF4jgE4Nc5rJ2U7Kvx+Q="
   },
   "kscreen": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kscreen-6.2.2.tar.xz",
-    "hash": "sha256-ogCrhAx49+XkIC9GMPYS7/7ETWLtkdm6p6BexnhYRfA="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kscreen-6.2.3.tar.xz",
+    "hash": "sha256-comxlZ7iZxV/m2z+eP1/+uGBM8pqlJ9ILSJRVZu5OWk="
   },
   "kscreenlocker": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kscreenlocker-6.2.2.tar.xz",
-    "hash": "sha256-HIVj6BG9qApqEp3VSJfDX7QDRbn1qg6c2Z0eKAgqdpk="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kscreenlocker-6.2.3.tar.xz",
+    "hash": "sha256-FDjIvb2OCY7MWg9togXm+uUlQB2c8T0nn1X69xPR5U8="
   },
   "ksshaskpass": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/ksshaskpass-6.2.2.tar.xz",
-    "hash": "sha256-8WTx49yaGDbm/44FxBLvHZ9De+GdRYP5sfa4DfdqC44="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/ksshaskpass-6.2.3.tar.xz",
+    "hash": "sha256-GHIZheT2KKnSo8qIxqxB+lLZktEpvcbN3n1BQLIbkBs="
   },
   "ksystemstats": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/ksystemstats-6.2.2.tar.xz",
-    "hash": "sha256-2zr6S9irdMYDUahcrxnlwLAJWjiKJLR9OpVyg9hd3/s="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/ksystemstats-6.2.3.tar.xz",
+    "hash": "sha256-W9Q6H9vwjElVTbIrkZdrGYQSpeAA4QnQEHW9JeYGFBo="
   },
   "kwallet-pam": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kwallet-pam-6.2.2.tar.xz",
-    "hash": "sha256-J7v6r2Txvvmn36uyp2tc8ibS5w9MrZt0D/gELFuCaoc="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kwallet-pam-6.2.3.tar.xz",
+    "hash": "sha256-rETUciK0QNFM34ZimQ7NzleOj2VHXvZ1mkx7nVhRSe4="
   },
   "kwayland": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kwayland-6.2.2.tar.xz",
-    "hash": "sha256-7FNMWmBXJl/qrBK24XPMgj+MuqZcmOUKsGfK+wGDDwU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kwayland-6.2.3.tar.xz",
+    "hash": "sha256-D9U50EKDh6TyT/qsyh0qUUEtTCrcQRltDt6VZQK7L9w="
   },
   "kwayland-integration": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kwayland-integration-6.2.2.tar.xz",
-    "hash": "sha256-kmMnAF5BHrfvVNc6xprL1PZNcpwQarXoN4BCRF31IW4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kwayland-integration-6.2.3.tar.xz",
+    "hash": "sha256-9QDDA2QmuqcPlO6zgIfMobEE8ct8KsJAZRuolt6hTC8="
   },
   "kwin": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kwin-6.2.2.tar.xz",
-    "hash": "sha256-+1wv8+gAdyLz+lKIcuZJTcIdSMimtjK3SEhjiUhrwGE="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kwin-6.2.3.tar.xz",
+    "hash": "sha256-66IKOVKZryNY/guh1iFsAEgOzdzJ1EUvd/emDB548QE="
   },
   "kwrited": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/kwrited-6.2.2.tar.xz",
-    "hash": "sha256-Q9tHMEKQ7OumYxqBqdGeeWI9hC6hhFTe1j/SuU8ALrU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/kwrited-6.2.3.tar.xz",
+    "hash": "sha256-fwL3PyQQmse8DuYbYa/9ztoYxh8OkWikPG/BHqbnYb4="
   },
   "layer-shell-qt": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/layer-shell-qt-6.2.2.tar.xz",
-    "hash": "sha256-B+a1sbOlQ7asOGvquwXh8P4NTTSnIPuam2K89CZAV1o="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/layer-shell-qt-6.2.3.tar.xz",
+    "hash": "sha256-AJQf7fxUIPZda+JHBLXMLwf1lx9bfAAUVmjO3HNlHhw="
   },
   "libkscreen": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/libkscreen-6.2.2.tar.xz",
-    "hash": "sha256-Nh6K8NDFpI+eSiOCFsMoNPlCTbQgQh/eQv1+OBNWUa0="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/libkscreen-6.2.3.tar.xz",
+    "hash": "sha256-p54GdZRLS2lxPobyz+PJd3V9RPJPGT8xGqVC6TgvIjg="
   },
   "libksysguard": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/libksysguard-6.2.2.tar.xz",
-    "hash": "sha256-7qiUfOWrj4L9k1JGTElBi9l0YJIbYUl+kRjQZWrw/Z8="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/libksysguard-6.2.3.tar.xz",
+    "hash": "sha256-rnsVfcys/oVw1UlOBQWKI5hg5fArjcs6O5IpSNo5CTU="
   },
   "libplasma": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/libplasma-6.2.2.tar.xz",
-    "hash": "sha256-30Panz10XO7OG8/CxnRhB1U7ufN78OwK0QJTQYx+YEg="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/libplasma-6.2.3.tar.xz",
+    "hash": "sha256-LoXzJFwQuAyEGYXER5+o9F+I9K8BprgFP9C324qcWO4="
   },
   "milou": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/milou-6.2.2.tar.xz",
-    "hash": "sha256-Z2hk5RT+xzrvNG8UC1dRSoYQiA+yUK9/jn9zv+zr1O0="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/milou-6.2.3.tar.xz",
+    "hash": "sha256-NxGG3iA+a1KNm12ZytfsPNXvXme9qWJNBsQ4WvMpAlc="
   },
   "ocean-sound-theme": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/ocean-sound-theme-6.2.2.tar.xz",
-    "hash": "sha256-bxmh2jl5BEnMkCo8ypUsLl2Tqh9GRDjHtXQDUt31l6U="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/ocean-sound-theme-6.2.3.tar.xz",
+    "hash": "sha256-7OsnYhVDzcGCQFHZw0DqAwOK/Iv0XBD+7ozd1ayIB9E="
   },
   "oxygen": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/oxygen-6.2.2.tar.xz",
-    "hash": "sha256-qIOPI2Orj8L/bo1XNcHwNKaWXDHxUVoWThQky7WKp7g="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/oxygen-6.2.3.tar.xz",
+    "hash": "sha256-LYdUmyVz4bDeDbFRFnubi+kEZ3+zUdAbU4e42ZX+z78="
   },
   "oxygen-sounds": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/oxygen-sounds-6.2.2.tar.xz",
-    "hash": "sha256-6R9fYq/fRGoPdpKBOp/QpW3QnV0Bmli2w7lZ2b9k3/w="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/oxygen-sounds-6.2.3.tar.xz",
+    "hash": "sha256-pslNLDH05ZBBJBAgKcGFYO402CG+nVkn/W9AHKWxDmk="
   },
   "plasma5support": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma5support-6.2.2.tar.xz",
-    "hash": "sha256-jiZld2i1Uzuxx67M1RZYtHphpmdQQ4v0slq5bWOoxzA="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma5support-6.2.3.tar.xz",
+    "hash": "sha256-xO7Ntf5SqWkojGPDVFAZqy0u9AS1UtcZ5g/6djFm8K0="
   },
   "plasma-activities": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-activities-6.2.2.tar.xz",
-    "hash": "sha256-sTM7vOCzaXAcmd0fv3Q1wUpnRFDD1BW9zmxEwwptT/s="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-activities-6.2.3.tar.xz",
+    "hash": "sha256-pi741F3rk0wBf6q806use2rfPHrUeRltOw+H832ziEc="
   },
   "plasma-activities-stats": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-activities-stats-6.2.2.tar.xz",
-    "hash": "sha256-Zl/uz78Ec77cbXfdYG9rJ3FWZybV6uXp8ndIgJX9EKU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-activities-stats-6.2.3.tar.xz",
+    "hash": "sha256-W+1GyGD1NwjT3mgw9M1VRHINGFHAB0ESPohR7i2+fvs="
   },
   "plasma-browser-integration": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-browser-integration-6.2.2.tar.xz",
-    "hash": "sha256-a8Smt5Qcig0S1S0WfLsUEKIl1DoPd9NTAXsslB5naw4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-browser-integration-6.2.3.tar.xz",
+    "hash": "sha256-/s5wowbUOiFfN8lHbYMY1bPbBQZSmcylmGE60CCMNPA="
   },
   "plasma-desktop": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-desktop-6.2.2.tar.xz",
-    "hash": "sha256-yD/mI5KyOZeUS6kJWc6ud7O0suawISI979rTaB0wrk8="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-desktop-6.2.3.tar.xz",
+    "hash": "sha256-Yh7xjmXXU3gyCIHAxdSGbzkDILCyq6/ryzPXVGFoYyo="
   },
   "plasma-dialer": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-dialer-6.2.2.tar.xz",
-    "hash": "sha256-6sfaDmcpcB9nIIg7EPimqVGLx8bofjXM84a5mFSnb2k="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-dialer-6.2.3.tar.xz",
+    "hash": "sha256-Ukz0HUt7SK7GenW1DvCxSH2lIdWfyHXpP4gCmIEbUCE="
   },
   "plasma-disks": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-disks-6.2.2.tar.xz",
-    "hash": "sha256-oBAbEN1vS7vdR5oM6K5gwvuamMyILKHhxZtTTGYaF+k="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-disks-6.2.3.tar.xz",
+    "hash": "sha256-tFtEm6azlXcsPkHrKx8c4XH0+KMFKenshhMUGk9IHLo="
   },
   "plasma-firewall": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-firewall-6.2.2.tar.xz",
-    "hash": "sha256-0slIvf/N+YHQ01Tj9ZjxXb6tGEbHwLTL/nqrH0HQstU="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-firewall-6.2.3.tar.xz",
+    "hash": "sha256-x7oY5/3Q7XK8Bq5YJengVpl42Nf6XU4j/pkL6BYyZ/4="
   },
   "plasma-integration": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-integration-6.2.2.tar.xz",
-    "hash": "sha256-0y0FS+aUdifwXdtXQmCmpJdoanyT7GLRySkWgHS/tTk="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-integration-6.2.3.tar.xz",
+    "hash": "sha256-v0Pkku9BneHnHLLcr/yWeT1FTAjz0v5LGg/tqqnMu30="
   },
   "plasma-mobile": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-mobile-6.2.2.tar.xz",
-    "hash": "sha256-DCo+14fav1i1FcdzPNqeB61b93N7+El9s7/qkNjJZ6I="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-mobile-6.2.3.tar.xz",
+    "hash": "sha256-Mma10wHNmF/2zaIEZm81m5iWsHeaL+B4Z8RPRRQFMkQ="
   },
   "plasma-nano": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-nano-6.2.2.tar.xz",
-    "hash": "sha256-XGxGvTzJAfatvAvzaYU96YNOwstvhWVQGBXdcv9uh8w="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-nano-6.2.3.tar.xz",
+    "hash": "sha256-oJX9nChafpuPR803tOAJ3NY7GuBMCovWYcx4RmpVOSc="
   },
   "plasma-nm": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-nm-6.2.2.tar.xz",
-    "hash": "sha256-jfmXvPFLEDG4soBVobz+IuVg6qSpGtKkJAKw24pExHA="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-nm-6.2.3.tar.xz",
+    "hash": "sha256-EDhCnLa135e4rudXceBR04E+rbvEgPK08j8iXRHtnHs="
   },
   "plasma-pa": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-pa-6.2.2.tar.xz",
-    "hash": "sha256-L8gxbV1IUcfwHPECE0A9PnfLekoEWEvA3GN5cenSJlQ="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-pa-6.2.3.tar.xz",
+    "hash": "sha256-AOyBDMJYzDjYYC9Tc753PBJHT73vSjyi/ZageOjpOxE="
   },
   "plasma-sdk": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-sdk-6.2.2.tar.xz",
-    "hash": "sha256-Tz/KKMFI7cHAlmiKChCCIYfXomJBakHUBLSDuMLAYg4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-sdk-6.2.3.tar.xz",
+    "hash": "sha256-8r7AyQAargJ2AXu792WSVkPCohEqvBd1U60cSosX0t0="
   },
   "plasma-systemmonitor": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-systemmonitor-6.2.2.tar.xz",
-    "hash": "sha256-IEzWc7kWRJe5trUpLYtNaHQYDogV5yQZ7Vr3ZpPj00U="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-systemmonitor-6.2.3.tar.xz",
+    "hash": "sha256-EtnGmNN1NcHExovtFejaE9fqRjb6DJSf7dIsOI63P7w="
   },
   "plasma-thunderbolt": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-thunderbolt-6.2.2.tar.xz",
-    "hash": "sha256-lVA5UAJmaQqfr4LYLsygvAWZ3ixweXWeDGyI2e+pYOM="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-thunderbolt-6.2.3.tar.xz",
+    "hash": "sha256-yxsJTEr7U1zKFKmPMVktm05Si3he+xmHMTsHp2xN2cA="
   },
   "plasma-vault": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-vault-6.2.2.tar.xz",
-    "hash": "sha256-LBC//UbV/dx409k0q2OQ1QKxAyX19vwikszEdo702K0="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-vault-6.2.3.tar.xz",
+    "hash": "sha256-5/uDsikjQ8xUR7eCYXEzDqcnsPRBORTz9U5tLCgfUVQ="
   },
   "plasma-welcome": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-welcome-6.2.2.tar.xz",
-    "hash": "sha256-DWDzg2WLBfggY7YDIxQk6Ok8OD0b4TcvAZBJlG5AX5E="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-welcome-6.2.3.tar.xz",
+    "hash": "sha256-poSSmGAHkG4GEU3acvLTAVcGGZHBryd0PtaWlKi8698="
   },
   "plasma-workspace": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-workspace-6.2.2.tar.xz",
-    "hash": "sha256-vsyJRz1X3MV0qNnWJsyDtEbfJWekeKZj+B1Y/W6j+FM="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-workspace-6.2.3.tar.xz",
+    "hash": "sha256-n2gAe83KcBV9k/ocHpJb/9h7IdK3EAXSpQ+KbyfdWZg="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plasma-workspace-wallpapers-6.2.2.tar.xz",
-    "hash": "sha256-fpl+ezHakeFsAfbktRdbvdhKuVeq96nvMKQUAJMRzTs="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plasma-workspace-wallpapers-6.2.3.tar.xz",
+    "hash": "sha256-pvYf0CsneYc9TTXewFiHwV7NUdo0vLHLoS5ivnsUOrE="
   },
   "plymouth-kcm": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/plymouth-kcm-6.2.2.tar.xz",
-    "hash": "sha256-yzg8HH06Fk3hmEF/SB8zIiNtuKXURBqL53RN1PdZ3Zs="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/plymouth-kcm-6.2.3.tar.xz",
+    "hash": "sha256-oRuXDjHyrbr/jHWm9UiCqdlQXJgzPh1aS/hVSnf/QNc="
   },
   "polkit-kde-agent-1": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/polkit-kde-agent-1-6.2.2.tar.xz",
-    "hash": "sha256-NRA1M2Dex1xH1gUo1lUKavypHZfUZuNaTf2yVP5s9eo="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/polkit-kde-agent-1-6.2.3.tar.xz",
+    "hash": "sha256-71XQ25jSz53iQ8B8lTR/T3LnUqk/9G8laPsjN0Mti18="
   },
   "powerdevil": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/powerdevil-6.2.2.tar.xz",
-    "hash": "sha256-QAby9JV0xOADa7Jb07Gh5cR6UhsmgG+kAw2Ac/2xe9k="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/powerdevil-6.2.3.tar.xz",
+    "hash": "sha256-VM8+PQvC+jV4r5Aet7fi5Wj7WfC3Acru73AX5VlUHsY="
   },
   "print-manager": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/print-manager-6.2.2.tar.xz",
-    "hash": "sha256-iKyxTmsrMG9pPFVvIfKPH/iuOTBAkO1WE5V2rdabsSo="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/print-manager-6.2.3.tar.xz",
+    "hash": "sha256-RKyOxYO5hs27eG5AxTR9f2OCbnfOIQ+LIWHHkwDrgdY="
   },
   "qqc2-breeze-style": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/qqc2-breeze-style-6.2.2.tar.xz",
-    "hash": "sha256-7jWHLJZKFepISB/UgiAAbkJez4VakcK6pNv4sj+KQ8s="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/qqc2-breeze-style-6.2.3.tar.xz",
+    "hash": "sha256-3LJHPKYLHbnGuBd46zHhPFmA/8EdbmogSMou5PK52VI="
   },
   "sddm-kcm": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/sddm-kcm-6.2.2.tar.xz",
-    "hash": "sha256-Z8h+5THWU0xl8/y4w3e1yg/4M5yTVWW5iYbKo/wqxN4="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/sddm-kcm-6.2.3.tar.xz",
+    "hash": "sha256-mpzD46nxNAAl0UM9f+O+5Hlx05kGdpL+JyYfrd2LXV4="
   },
   "spacebar": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/spacebar-6.2.2.tar.xz",
-    "hash": "sha256-bLhNDcVKtKlGoZUD41sffLW3O59XE0Nt0gu0U26Xg3k="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/spacebar-6.2.3.tar.xz",
+    "hash": "sha256-n0z8aCp4W21m8C+8vLQVrNU160XukngScxoPDCCiP6I="
   },
   "systemsettings": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/systemsettings-6.2.2.tar.xz",
-    "hash": "sha256-pTmeHdq12GxM98Y8NNfMp1mbG2zjjLyp1AVgIs9KSEQ="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/systemsettings-6.2.3.tar.xz",
+    "hash": "sha256-RPAFD8nFR4jbaQi9+8n5o7HRqxh2OrCQfQgV0WPXwTo="
   },
   "wacomtablet": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/wacomtablet-6.2.2.tar.xz",
-    "hash": "sha256-Uj7gUVuHSXi4i77qTlbatgGliIHubbC5bQOc/yMvGEY="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/wacomtablet-6.2.3.tar.xz",
+    "hash": "sha256-poG8k45ljTrBvzcjvctRvZHk2BiOh0nRDzoPFvWlBb8="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.2.2",
-    "url": "mirror://kde/stable/plasma/6.2.2/xdg-desktop-portal-kde-6.2.2.tar.xz",
-    "hash": "sha256-Zp+cFEaptzSQw+0UKJWyJzjtqYh+7L9izNnW0QUKPdM="
+    "version": "6.2.3",
+    "url": "mirror://kde/stable/plasma/6.2.3/xdg-desktop-portal-kde-6.2.3.tar.xz",
+    "hash": "sha256-XyrRCMQga5a0h2DvCT3re5NRhYNsXM53oz5JyvPddNo="
   }
 }
\ No newline at end of file
