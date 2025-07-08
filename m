From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.3.5 -> 6.3.6
Date: Tue, 08 Jul 2025 18:34:58 +0000
Message-ID: <423558.patch.56e3ac24f80c@nixpkgs.nixlore.dev>
In-Reply-To: <423558@nixpkgs.nixlore.dev>
References: <423558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423558/commits/56e3ac24f80cecab5416f104f4289cb0f8eb84c0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 402 ++++++++++++-------------
 1 file changed, 201 insertions(+), 201 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index b9d56e3d7c95..a9dc53b3c1f0 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,337 +1,337 @@
 {
   "bluedevil": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/bluedevil-6.3.5.tar.xz",
-    "hash": "sha256-DuDbv+445vKtvtfRC43vEopPmZvL4p8DXDvUTwpu/LA="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/bluedevil-6.3.6.tar.xz",
+    "hash": "sha256-G0vzHsVL689DiN5hsI2fbXf//wCY6aiHhTlRHUZvI4s="
   },
   "breeze": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/breeze-6.3.5.tar.xz",
-    "hash": "sha256-WAPY49Tt994m4t8h7ChmK2EaC8pQXDm5kcd2PbpgJqs="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/breeze-6.3.6.tar.xz",
+    "hash": "sha256-6mUyoVQqtDI/EqefogyMAT10eEQ8e6uq+235Z3w3L8Q="
   },
   "breeze-grub": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/breeze-grub-6.3.5.tar.xz",
-    "hash": "sha256-+VsB3HrZdRz9nB78eqSbNCkfkxtWJUXhuwBg3kCzoEY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/breeze-grub-6.3.6.tar.xz",
+    "hash": "sha256-Iy2Hl7GxnvhiOK8g3lA0xeQk7MyS9Zlwsc0dhb5sD2c="
   },
   "breeze-gtk": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/breeze-gtk-6.3.5.tar.xz",
-    "hash": "sha256-spJicqyQjcDBIXWTMzFs/lVnxZHZdXJOLUUxFBUHWA0="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/breeze-gtk-6.3.6.tar.xz",
+    "hash": "sha256-IgiiXpr4Ezl5Z5eKZt8g6bHgPZL0/JGdKHMxEMgTyi8="
   },
   "breeze-plymouth": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/breeze-plymouth-6.3.5.tar.xz",
-    "hash": "sha256-/3GTud0REb1ZsYEHyau0ov3nBj2MZkT15OcFHc3HsZU="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/breeze-plymouth-6.3.6.tar.xz",
+    "hash": "sha256-8C41emQ1fnaYiR6jfjiPoVHeedkcIRk2QRA+ry6QcY0="
   },
   "discover": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/discover-6.3.5.tar.xz",
-    "hash": "sha256-CCLh+uB4oA4ylbV44AVNHgmNrKdddedpxMGtqTfws6A="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/discover-6.3.6.tar.xz",
+    "hash": "sha256-YKRfyZT2dgLkGTQYH6ic1fpxCMUveG8Up1y17RTDMGY="
   },
   "drkonqi": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/drkonqi-6.3.5.tar.xz",
-    "hash": "sha256-0Mk/D8G0IDtiRdOi9OnIXUFhVw0UoU2B7tWk69Wt/80="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/drkonqi-6.3.6.tar.xz",
+    "hash": "sha256-7jc8XjEG39GhkEOCpPy9Q7XGh1WVV7noXq/VkBwh5l0="
   },
   "flatpak-kcm": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/flatpak-kcm-6.3.5.tar.xz",
-    "hash": "sha256-H+8vTOZjpnlr0gWmumjGcnbXzjN72uKW/mO4iZDt/zA="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/flatpak-kcm-6.3.6.tar.xz",
+    "hash": "sha256-bbOJeqiUM/cNlN6GOz2yJyrAmi6lfnVJoS43CYKaCUk="
   },
   "kactivitymanagerd": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kactivitymanagerd-6.3.5.tar.xz",
-    "hash": "sha256-FUR351a/7aqUFZyIbA1t1jvHCcHzvMisxJhMiPfDP9U="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kactivitymanagerd-6.3.6.tar.xz",
+    "hash": "sha256-VGC6JE/e7p/zodq/nEUzNQQ1rU/8FTsKaGNW5OHbfdo="
   },
   "kde-cli-tools": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kde-cli-tools-6.3.5.tar.xz",
-    "hash": "sha256-8EekZ1bIgvk5LGTj5irQmKsY838fNb38YggrFKemkDc="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kde-cli-tools-6.3.6.tar.xz",
+    "hash": "sha256-mgJrUWSzE8FlI/5kT8mOJWI2QciSfkaIOSwFFe6The4="
   },
   "kde-gtk-config": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kde-gtk-config-6.3.5.tar.xz",
-    "hash": "sha256-RQrbVRLDDEpau6djxPkoYeoYujNM2FohE+3lReFXwjY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kde-gtk-config-6.3.6.tar.xz",
+    "hash": "sha256-zkDCXZhT6pQPrnYTTG+J1rp1XQwFeA39jl5URKn3UrU="
   },
   "kdecoration": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kdecoration-6.3.5.tar.xz",
-    "hash": "sha256-bhVXEPXzp5m0fZBriiphFqlR3uPRkP4VvHJBPKljPwc="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kdecoration-6.3.6.tar.xz",
+    "hash": "sha256-WphPrZDzq0eK2IO/TxxOaMZVUfhzvSUQfdTPrg8P6ho="
   },
   "kdeplasma-addons": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kdeplasma-addons-6.3.5.tar.xz",
-    "hash": "sha256-J7xDCi1PX/hbAsEgxFr+PgIoflsTvXMOq7jtSE1epLo="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kdeplasma-addons-6.3.6.tar.xz",
+    "hash": "sha256-KnOd+HZdno4YOb/2NwzoUz4Noyy6fRCmwcYBbJ7X76s="
   },
   "kgamma": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kgamma-6.3.5.tar.xz",
-    "hash": "sha256-FgZi3xHwzXzNqpfBbmNFIqsMhuWi1JzhQ4mZ/mWXmSs="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kgamma-6.3.6.tar.xz",
+    "hash": "sha256-cWpbMXIoEhdq39nSFpV8YDutDDKbi/69iv0Dp/vK+Es="
   },
   "kglobalacceld": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kglobalacceld-6.3.5.tar.xz",
-    "hash": "sha256-92yf9N8PbeDJ7kdcfjV0l/d9JhWnrdCXtmndaLWaaQA="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kglobalacceld-6.3.6.tar.xz",
+    "hash": "sha256-mptRXGWKGx0oe3XQyShne3pNTgb3OsQe4bw2KuYuKIU="
   },
   "kinfocenter": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kinfocenter-6.3.5.tar.xz",
-    "hash": "sha256-QDVErutgb/s75V2kIT0XEsv5NTTAmC44IErYY+Aa6MM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kinfocenter-6.3.6.tar.xz",
+    "hash": "sha256-pYRLUTaH7YQUsfnU0rultG2qrlTZF/pjyKHdH4AEuVA="
   },
   "kmenuedit": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kmenuedit-6.3.5.tar.xz",
-    "hash": "sha256-EsPBJegT+C1XJ68dYmIIMPXdXdWyAkjxYYWR4jXuk0s="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kmenuedit-6.3.6.tar.xz",
+    "hash": "sha256-vY+9JGf4LABrKOd0Pyy1UYBzoXDQTeUROgGFO8QZZQ4="
   },
   "kpipewire": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kpipewire-6.3.5.tar.xz",
-    "hash": "sha256-mbYSu+D+P0QFT8VxMeBfwAX2dczAcaCItaDxVNA68vc="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kpipewire-6.3.6.tar.xz",
+    "hash": "sha256-Yk/aZDYZtUbqQM9VKk43gnmXi3E3Q0LYQtilkMQwSrU="
   },
   "krdp": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/krdp-6.3.5.tar.xz",
-    "hash": "sha256-aldaFtzFOJbfDIId491JNA8eI8Bhz7Uotrx+NJn/wuY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/krdp-6.3.6.tar.xz",
+    "hash": "sha256-W4iOf1NheyexWA4WZWKyMhbYjrbbZQ8az2X90SljUpU="
   },
   "kscreen": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kscreen-6.3.5.tar.xz",
-    "hash": "sha256-cdy3kCFoHY5I2Bm4EOZzboiypGTmsVml9w/pRfqRCiU="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kscreen-6.3.6.tar.xz",
+    "hash": "sha256-wXOb7nnxma6ZCKbQTVPtEDj6jbfJFbCtrmi69hNeUY0="
   },
   "kscreenlocker": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kscreenlocker-6.3.5.tar.xz",
-    "hash": "sha256-eW7zTpH5fb6xkAKw/0QA63MtrJHVGEo5m/nlveI2qPY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kscreenlocker-6.3.6.tar.xz",
+    "hash": "sha256-equN6dkixSpEAgWFbTOFU/QHJVhRb3GmmpGp9W14lQE="
   },
   "ksshaskpass": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/ksshaskpass-6.3.5.tar.xz",
-    "hash": "sha256-38BKYTDVjVYfsO6PrioSf4haqOLe4IdznaMEOHlHrY8="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/ksshaskpass-6.3.6.tar.xz",
+    "hash": "sha256-YgA/MM1z77YD7tEbaNhZQG/K2p47Mln7eayU56oqJ80="
   },
   "ksystemstats": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/ksystemstats-6.3.5.tar.xz",
-    "hash": "sha256-4v2Lo/0K4P+RCz/Zb2F1adG/sAwnloaf61+PszTvQ1U="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/ksystemstats-6.3.6.tar.xz",
+    "hash": "sha256-6WQDAxUndCrUJV1zUnTStY88J3L82ETs0WGNe7L1EyM="
   },
   "kwallet-pam": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kwallet-pam-6.3.5.tar.xz",
-    "hash": "sha256-qUOpVXVE2Opr3ibsFlw+yLfAKoF7bnxAbFV67iaaPN4="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kwallet-pam-6.3.6.tar.xz",
+    "hash": "sha256-kcwv37sQLEXXhzTkhCEmoOKR+zbhwC2g67cTavqhaJ8="
   },
   "kwayland": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kwayland-6.3.5.tar.xz",
-    "hash": "sha256-D8Hw7N1TDlKExs8NHO1IRRQyKEvGXG5NhXihOgnf970="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kwayland-6.3.6.tar.xz",
+    "hash": "sha256-kDaL35Gufib9O35LL196Tmm5npTtwUlVM3GRIl2T/9Q="
   },
   "kwayland-integration": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kwayland-integration-6.3.5.tar.xz",
-    "hash": "sha256-iVnwHXG9zZ3eMsSt6GP1SNeSAyZ/R/gmR8qP+nN2iX4="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kwayland-integration-6.3.6.tar.xz",
+    "hash": "sha256-rkaAfHOfK9+shnwBRgcsjYE6yqPOHm23B1A5KJZQWMc="
   },
   "kwin": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kwin-6.3.5.tar.xz",
-    "hash": "sha256-1xzay6s1+BOeeZ/gATJI9o6AK6UWQRtEbV1mwwvX5ew="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kwin-6.3.6.tar.xz",
+    "hash": "sha256-J/IgXwbVjx0fSA0qlK4kAiwvlbnB/cWlSfjhQ3E/zhI="
   },
   "kwrited": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/kwrited-6.3.5.tar.xz",
-    "hash": "sha256-JijIieIDhUmdxqC5lbuNIffSXX/+pNfrvh5EZdaWZm8="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/kwrited-6.3.6.tar.xz",
+    "hash": "sha256-00f3aDwmMq/RM0PpI+nODVPx+CL6flZIdUAaArwnN9Q="
   },
   "layer-shell-qt": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/layer-shell-qt-6.3.5.tar.xz",
-    "hash": "sha256-cGLKDlDczpfdEdit8bhtSfHFZCPyNB3Os+pA3EggbiU="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/layer-shell-qt-6.3.6.tar.xz",
+    "hash": "sha256-vY0aeXH7cgsvFHXkIeTkJZktDsIsEGBHCBx9ohzQsvw="
   },
   "libkscreen": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/libkscreen-6.3.5.tar.xz",
-    "hash": "sha256-Wl0Uus/smwWRwebW4U85jmlDZsH/Lzj24M11LtqRueM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/libkscreen-6.3.6.tar.xz",
+    "hash": "sha256-sjzG3FHJcORRI3LmvvBvU3j8/NefoBeLZrgfBjCKJJA="
   },
   "libksysguard": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/libksysguard-6.3.5.tar.xz",
-    "hash": "sha256-NsAfjIIYwXUGLooNssB8o5q+rDT8YtfmtIGU8FO8NSM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/libksysguard-6.3.6.tar.xz",
+    "hash": "sha256-FPl9k4cBitxiM4Dd5jsqj1lopPvQr7E5MciW0g92vPs="
   },
   "libplasma": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/libplasma-6.3.5.tar.xz",
-    "hash": "sha256-UBLIPS2iZd6WBwm08hOPOXiqROH7K7DWs++V3pjm6uQ="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/libplasma-6.3.6.tar.xz",
+    "hash": "sha256-sbOu0flwxJ8AXjbvVKBUUJPF3MJTV66emqmyVwgns0Q="
   },
   "milou": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/milou-6.3.5.tar.xz",
-    "hash": "sha256-vPTHP2I/oFEL0YXmHk5VsnX9yIpOXdMRheC3I2ZvyPo="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/milou-6.3.6.tar.xz",
+    "hash": "sha256-hIq8i7K0Brkdc5TY9skOQr6j3RloUK7iUjzNyoZLoP8="
   },
   "ocean-sound-theme": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/ocean-sound-theme-6.3.5.tar.xz",
-    "hash": "sha256-5qsu8Sujks2tvE+hBDpKHVQZthd6CGgi9ox6W1IXmMM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/ocean-sound-theme-6.3.6.tar.xz",
+    "hash": "sha256-HUwvfbr9ND59wOo0txxRiOHVY+uw3jdfILc5B3rDSw0="
   },
   "oxygen": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/oxygen-6.3.5.tar.xz",
-    "hash": "sha256-el8Gp0xF7amZqW+OtbLW5Yvqk8OX3xSEtIkoZ32v1z0="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/oxygen-6.3.6.tar.xz",
+    "hash": "sha256-AJQjB7z3U0Mi4W+lvX1fRBwXdjkTqbwuQzYVpRMT5jU="
   },
   "oxygen-sounds": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/oxygen-sounds-6.3.5.tar.xz",
-    "hash": "sha256-QFjwO+89nHNKZ5qvbmDO6y6EUAcHi0tlSh88kNKCLlY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/oxygen-sounds-6.3.6.tar.xz",
+    "hash": "sha256-ZGUS2JqAfoD58tVmb6ygq47i4A35ZZWis4/lvt9kaK0="
   },
   "plasma-activities": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-activities-6.3.5.tar.xz",
-    "hash": "sha256-7uVaTt4tl3+R2lp/3tbdIa6mwu5PXZ3xFoJwqNYdGfo="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-activities-6.3.6.tar.xz",
+    "hash": "sha256-M9skCgaPsJwOOjsbLLflwwGtntSl5D8AUOCtaSKQOSg="
   },
   "plasma-activities-stats": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-activities-stats-6.3.5.tar.xz",
-    "hash": "sha256-ZU+sklcd7L2lG9yf7bjA4+X3DXQvcQkZhMELE38cxG4="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-activities-stats-6.3.6.tar.xz",
+    "hash": "sha256-Fcn810Tq2DEFvhG/5obCakrP6xoyGRGHz7StnXUAEOI="
   },
   "plasma-browser-integration": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-browser-integration-6.3.5.tar.xz",
-    "hash": "sha256-/+EdOQ8xEtvmfxx9vIAAodQUdJrpxn/np5SJ8grjwko="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-browser-integration-6.3.6.tar.xz",
+    "hash": "sha256-PECe+/bDcHgMCubvHjmzjSZ3Wxz9Nz23SBYk29FYhx0="
   },
   "plasma-desktop": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-desktop-6.3.5.tar.xz",
-    "hash": "sha256-BH956THyCUNUsYTUsfypFUpzLHSYvxhxqAECB/gCn5o="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-desktop-6.3.6.tar.xz",
+    "hash": "sha256-IQ4h/WcwKcrn3+QqU+UcmDVS+fzSbJP/kW6TGYCkpt0="
   },
   "plasma-dialer": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-dialer-6.3.5.tar.xz",
-    "hash": "sha256-sbuKAI+g4w1TGTAdppr5et2Uus5OUEkXBmpxMUDBt1M="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-dialer-6.3.6.tar.xz",
+    "hash": "sha256-1czY4+wgMWFPBvoqdDubkK0PDcwdiT7RZBqiXinGoHg="
   },
   "plasma-disks": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-disks-6.3.5.tar.xz",
-    "hash": "sha256-6vMIr/1yB+6FRK55yZ03a/f56J4iiwE71xavnFMNb80="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-disks-6.3.6.tar.xz",
+    "hash": "sha256-3UyaXLkZBd/gsgwfUsopcwNwAaFRYO77lrm+fYciPTE="
   },
   "plasma-firewall": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-firewall-6.3.5.tar.xz",
-    "hash": "sha256-cj7lwTHUmlocJYoPAFtSsrww+Jq1DcJWRC8RS+RO+fQ="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-firewall-6.3.6.tar.xz",
+    "hash": "sha256-uL/0V5k1H1a7u3aHu7z8gDqgUXL1YPUqcYcQjNC5hP4="
   },
   "plasma-integration": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-integration-6.3.5.tar.xz",
-    "hash": "sha256-25RRAKxGG5vgG6N069BHwwm08HdmaMpXBWCHAJTQkRo="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-integration-6.3.6.tar.xz",
+    "hash": "sha256-/168gyoFOiCB/EFMjQUP9nTJikEn4kDuYlnJXjNGA2o="
   },
   "plasma-mobile": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-mobile-6.3.5.tar.xz",
-    "hash": "sha256-Bnxd7xZOqMU0qRD7V7TdabHIOmh3l17+vht7J0BF9Jc="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-mobile-6.3.6.tar.xz",
+    "hash": "sha256-FwfC2akD4fbVgbbwMlBeetMgt8YC+le0QzSynJJkUKo="
   },
   "plasma-nano": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-nano-6.3.5.tar.xz",
-    "hash": "sha256-/qNsyIFyyGmfbGQ82umgH5JAinaUKiPrVld9zw/DjV8="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-nano-6.3.6.tar.xz",
+    "hash": "sha256-7fZ30PLsF8Gw6yMFeyuSRJ303Po+VGoRhDBAeCKK854="
   },
   "plasma-nm": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-nm-6.3.5.tar.xz",
-    "hash": "sha256-FAHNOR5oTLkaKtyJ4CWlKEVctoPM3PFSpgVwEpM2I/k="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-nm-6.3.6.tar.xz",
+    "hash": "sha256-qgrnVERytF+6XFH5A1kwTA6EEzZPxtleHMFQUiLMGWc="
   },
   "plasma-pa": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-pa-6.3.5.tar.xz",
-    "hash": "sha256-pm//c61ZxH0KDE8axDSa+81Td+eSjt1oSfWn5OEcAZg="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-pa-6.3.6.tar.xz",
+    "hash": "sha256-t9nGnlEnGBAUzmVc/WrjrsB4GmxwklNkmlKQ14KTrOE="
   },
   "plasma-sdk": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-sdk-6.3.5.tar.xz",
-    "hash": "sha256-cOBH/yxXURTLs254LD4EWyUyWoDY/XpAG9gVjD+ynNM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-sdk-6.3.6.tar.xz",
+    "hash": "sha256-JnuNEfWxtTKGsxMz0ClEGpeKWTinaVc4YGzx6kKTkJA="
   },
   "plasma-systemmonitor": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-systemmonitor-6.3.5.tar.xz",
-    "hash": "sha256-cudaSypUb+mGlOWySQUOM1i6rgscOSV6D9pyBqZ3phA="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-systemmonitor-6.3.6.tar.xz",
+    "hash": "sha256-DtZywOdF3SbrEi6Zbvc2dKUy46z3Gi4sPvd7ymFZIhI="
   },
   "plasma-thunderbolt": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-thunderbolt-6.3.5.tar.xz",
-    "hash": "sha256-RHLy64VCp5dq4c3aAC1CIBmhFm3r6QIYCneImpAkhD8="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-thunderbolt-6.3.6.tar.xz",
+    "hash": "sha256-xtEGCMit11ZGXRhtmUD8yTxUMfuCnmBXvFcsdwBDlKU="
   },
   "plasma-vault": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-vault-6.3.5.tar.xz",
-    "hash": "sha256-psyOrngWcfYtRl3J7EU2BECaJKXJqRyivQKRIrfQHnM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-vault-6.3.6.tar.xz",
+    "hash": "sha256-Bq7iFC6UQ95vzFx9GSNc0dCUmF35qztwD0wNXPbLVK0="
   },
   "plasma-welcome": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-welcome-6.3.5.tar.xz",
-    "hash": "sha256-fuRzKbKUZUm36lPKE8LUpZLSmh7mO5Lo73sF3Dd8cMY="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-welcome-6.3.6.tar.xz",
+    "hash": "sha256-RMTynEEcyVYXDIF4C4h0ZrBM9saN5uFF4y1cZ4mkiEM="
   },
   "plasma-workspace": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-workspace-6.3.5.tar.xz",
-    "hash": "sha256-f1CPbKJ9fWFe7ieRndCw+U0Wi6gcOk1UOWgEa8y3h/I="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-workspace-6.3.6.tar.xz",
+    "hash": "sha256-WlcseFhwGLx7ZM9/1pGo8Fj94DD/y5iOHk18AaPoeMA="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma-workspace-wallpapers-6.3.5.tar.xz",
-    "hash": "sha256-ipG/gDePFrEvmiAcclLPC6a5DT43hqNll7OyEV+A23w="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma-workspace-wallpapers-6.3.6.tar.xz",
+    "hash": "sha256-Ab5OQc5P66ie4A2XaECWvOXpSjpV+toGMyc6lZz9F58="
   },
   "plasma5support": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plasma5support-6.3.5.tar.xz",
-    "hash": "sha256-6CVJ3gQ+i++iFWrYHK98eoFRkUnNeqgE/9YCoMSlSL4="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plasma5support-6.3.6.tar.xz",
+    "hash": "sha256-vqIHXXfehkkMobpC290OeQnWqAtb58Z7lxsgp2m4qvM="
   },
   "plymouth-kcm": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/plymouth-kcm-6.3.5.tar.xz",
-    "hash": "sha256-ZvD+YUe70EACAzec0xIDs2ZC2Pe64Px5AGjpWFN/h00="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/plymouth-kcm-6.3.6.tar.xz",
+    "hash": "sha256-hBKVGmLiMxa1XFMbAd8BXnEdwT4XkpB//AyIiRXnSx0="
   },
   "polkit-kde-agent-1": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/polkit-kde-agent-1-6.3.5.tar.xz",
-    "hash": "sha256-WAcbNSmlO2yZ8aKrUbRSxxusAtH0RW60sBScm8m9W6A="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/polkit-kde-agent-1-6.3.6.tar.xz",
+    "hash": "sha256-1I3Mqd8UPac3qXDFNkGjVC4tJlKMZBDru8/vh+SdJng="
   },
   "powerdevil": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/powerdevil-6.3.5.tar.xz",
-    "hash": "sha256-ppiD1hVuemd8jRy1zZFaieJGaSdO8ZZtXZzrMTJQ2lM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/powerdevil-6.3.6.tar.xz",
+    "hash": "sha256-yNj+jE3AmR6BP64+1mwclC+WPYjoWTlYJalHJXMxqvI="
   },
   "print-manager": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/print-manager-6.3.5.tar.xz",
-    "hash": "sha256-dxUfOVrZHtprZE62yH/iib4ZjqtBwDnmC9uzsW1VmsE="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/print-manager-6.3.6.tar.xz",
+    "hash": "sha256-Qmv4drIgc7cLzy3DWHC9IdeVF8Qp8muYx4aQ6SjOZQs="
   },
   "qqc2-breeze-style": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/qqc2-breeze-style-6.3.5.tar.xz",
-    "hash": "sha256-MHqit3HhWFHXAWmah3TrSCYaoRewv/+dqBwzlPuNS+o="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/qqc2-breeze-style-6.3.6.tar.xz",
+    "hash": "sha256-ChHSLgDaWEeAQbRQg68w0nTztnekroMCWDTWnGZdhfY="
   },
   "sddm-kcm": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/sddm-kcm-6.3.5.tar.xz",
-    "hash": "sha256-tJBj8KKKPkLbpsbe5nWj1TPXJ8M/Q76JEPZAa1x9CNI="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/sddm-kcm-6.3.6.tar.xz",
+    "hash": "sha256-WeXcuhNveUMgGyE7jcr7NUmA7Zlm4Cwa8UZLZ3hVOy0="
   },
   "spacebar": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/spacebar-6.3.5.tar.xz",
-    "hash": "sha256-r5hOC4wDgLdPeL/2+UbXzmhtMSa+ylTV7oXvcRRRrXM="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/spacebar-6.3.6.tar.xz",
+    "hash": "sha256-oMzuPGu8Ts7FXdFUB5YYAGk1MtlcdScuelaV7AtNyhM="
   },
   "spectacle": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/spectacle-6.3.5.tar.xz",
-    "hash": "sha256-3vyxsuooW+jF2cnt44mmYo4Lzl2Z0JFs6SWGVSOe8WA="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/spectacle-6.3.6.tar.xz",
+    "hash": "sha256-A5+cZDd+XIAvXLo1X3eKBHVl0IuOncTDCtQqcd0ifHI="
   },
   "systemsettings": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/systemsettings-6.3.5.tar.xz",
-    "hash": "sha256-3Qu1QUBb7RVHRjPNitkKme/MdjuSPaYPtAtpLCrW5Iw="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/systemsettings-6.3.6.tar.xz",
+    "hash": "sha256-wchyuX+/XvgPhL5JDCcvZnVj0bb3FrP0uyNNrZ4S14Q="
   },
   "wacomtablet": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/wacomtablet-6.3.5.tar.xz",
-    "hash": "sha256-fXAzHewvgLLFZOeIGyX2Ka36Uu/Hr2DfmhVHnrUy8Lc="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/wacomtablet-6.3.6.tar.xz",
+    "hash": "sha256-w8ptdq8dZiR1rs2OSAptUuQFLULT35rdlEavI0R7/nU="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.3.5",
-    "url": "mirror://kde/stable/plasma/6.3.5/xdg-desktop-portal-kde-6.3.5.tar.xz",
-    "hash": "sha256-DCvcVypvQO5F0b2gkO10JVGwyjSMRpuhRw+HRTlabPg="
+    "version": "6.3.6",
+    "url": "mirror://kde/stable/plasma/6.3.6/xdg-desktop-portal-kde-6.3.6.tar.xz",
+    "hash": "sha256-mddzzKzh/pL5aoxWL5cCux/xaYFeAU13TzO0FaRmfGM="
   }
 }
\ No newline at end of file
