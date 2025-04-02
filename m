From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.3.3 -> 6.3.4
Date: Wed, 02 Apr 2025 06:14:10 +0000
Message-ID: <395385.patch.193958bfbce0@nixpkgs.nixlore.dev>
In-Reply-To: <395385@nixpkgs.nixlore.dev>
References: <395385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395385/commits/193958bfbce00ea2ea298a447de9d4f11cb63f0c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release notes because upstream is having releng issues.
---
 pkgs/kde/generated/sources/plasma.json | 402 ++++++++++++-------------
 1 file changed, 201 insertions(+), 201 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 9fc859c3d4d1..cfd1223fb2d9 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,337 +1,337 @@
 {
   "bluedevil": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/bluedevil-6.3.3.tar.xz",
-    "hash": "sha256-Bgzs7agWneY2/fTIYVGo/WgwcZVqQXYcbjibN7xGpeo="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/bluedevil-6.3.4.tar.xz",
+    "hash": "sha256-VZtwsbJngjn2iiIDlHLpB25uMC4DnnJVpEDUhXPHD7o="
   },
   "breeze": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/breeze-6.3.3.tar.xz",
-    "hash": "sha256-4HyV4m3rACpLbzQi/Hy4vW3x1gpVBkyS6bF/9aiXluQ="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/breeze-6.3.4.tar.xz",
+    "hash": "sha256-l69TDnRurqQj90Fpf5HrR65ejog77z01P7Ja0LXtFaw="
   },
   "breeze-grub": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/breeze-grub-6.3.3.tar.xz",
-    "hash": "sha256-p/zV3SLC0ahjUqN8JNvMl4GP1sAyuW7AVdXxgiyShU0="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/breeze-grub-6.3.4.tar.xz",
+    "hash": "sha256-bKyzbyAqi/B6RacpXB/Rf6vUp0d2LJnryiC70kbk+ik="
   },
   "breeze-gtk": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/breeze-gtk-6.3.3.tar.xz",
-    "hash": "sha256-h0tztP9NjX/eXJTfMD27O6uX3hF+4h7QXpWXEhmSw8M="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/breeze-gtk-6.3.4.tar.xz",
+    "hash": "sha256-bBWYHTyU6xKp2YDvTP2zCJgj5YND152LL9NGrG0FVm8="
   },
   "breeze-plymouth": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/breeze-plymouth-6.3.3.tar.xz",
-    "hash": "sha256-AoXZfFrtT2kNO5NjcC5z1pDHodhrAD6RwWXB+qzXtl8="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/breeze-plymouth-6.3.4.tar.xz",
+    "hash": "sha256-G3PdRH24BJorFXQocLNJnluLTW9R+x3WuqVxib86SJQ="
   },
   "discover": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/discover-6.3.3.tar.xz",
-    "hash": "sha256-3imtfpFOm70wo0ZiIvlUJElYOHGv6FasoAcUCc9cWG0="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/discover-6.3.4.tar.xz",
+    "hash": "sha256-KhjK7Wc0k8vrhAqhZmJtQoMnLJdXivC/Z+iIe2cs89g="
   },
   "drkonqi": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/drkonqi-6.3.3.tar.xz",
-    "hash": "sha256-H7llXwtpcy+kwVa0MydX4MHy/RAHEHTP9bkbIQd1s74="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/drkonqi-6.3.4.tar.xz",
+    "hash": "sha256-2I502PlRJeO2T03/Jf72yq+b8Xm9xcwFkbTBXUZrQAs="
   },
   "flatpak-kcm": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/flatpak-kcm-6.3.3.tar.xz",
-    "hash": "sha256-fVqTKHOKTozzOUF7qmPyuUG1FH5Q1g2fEc9A0+ydppU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/flatpak-kcm-6.3.4.tar.xz",
+    "hash": "sha256-XZb2Uyx6BYQndL02aUlwDKKHbl9epDuUmR6KykvavtQ="
   },
   "kactivitymanagerd": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kactivitymanagerd-6.3.3.tar.xz",
-    "hash": "sha256-9mi+CY9NaODXJ/Kj/NZuC1Ik7q3NzuePwYh/dEeAiP0="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kactivitymanagerd-6.3.4.tar.xz",
+    "hash": "sha256-T1C15X+DsoqIg5MYY0hHdkSHe4icMAZR4OBt137pdQI="
   },
   "kde-cli-tools": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kde-cli-tools-6.3.3.tar.xz",
-    "hash": "sha256-Ze5koaYYC60A8/AB68jRcFJusSUB9bLLTiih87zyZkQ="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kde-cli-tools-6.3.4.tar.xz",
+    "hash": "sha256-igD17Aqy4nBuy17SbAt9+QUk/Uac0VdphHbjpUo4VSI="
   },
   "kde-gtk-config": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kde-gtk-config-6.3.3.tar.xz",
-    "hash": "sha256-/S0iSanMMYhJrnkCAlO/NxDG0LTmx9IIji5j0cMP8u4="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kde-gtk-config-6.3.4.tar.xz",
+    "hash": "sha256-9z78GNRufm5lFRN+cb+Nl9oOW0ltYFBug3HGt7It9KQ="
   },
   "kdecoration": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kdecoration-6.3.3.tar.xz",
-    "hash": "sha256-ZWcrm9ANHC0Y/wKLAo64BUvEdtZF4lr6fcKK3UMB4Qs="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kdecoration-6.3.4.tar.xz",
+    "hash": "sha256-udBJqfWmNZhW5m260HabSBiSEK1/iz4AnaK0rigTeJo="
   },
   "kdeplasma-addons": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kdeplasma-addons-6.3.3.tar.xz",
-    "hash": "sha256-Vfj/DfWSHUhUnNWb7ZGunoV1sZADEIn4CXK5RBuA1zM="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kdeplasma-addons-6.3.4.tar.xz",
+    "hash": "sha256-rTZh45am4t7v5tTVxosl0xZj3jDX5q6r3k/qlaNogac="
   },
   "kgamma": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kgamma-6.3.3.tar.xz",
-    "hash": "sha256-xmK6pGoSr/T6qYGJ2UKC0c4HMfyw6CESwgGaPZPg4MU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kgamma-6.3.4.tar.xz",
+    "hash": "sha256-/Dxhse6ggH/wRx5OicsO+gv4txCTPhWfeUBQmC2eTds="
   },
   "kglobalacceld": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kglobalacceld-6.3.3.tar.xz",
-    "hash": "sha256-+MVCTtK4HXmgFaFoyRFuJREmmNvK0cBJBzcpdSYANWE="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kglobalacceld-6.3.4.tar.xz",
+    "hash": "sha256-gn0TbhkStiSQJkv+bAPOTp2dAHc+ctN3/OI/AL9w6tk="
   },
   "kinfocenter": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kinfocenter-6.3.3.tar.xz",
-    "hash": "sha256-JhguIV5VtPOrYOmAu65dCxpnlUBtEZAe0zgi6EgS7qI="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kinfocenter-6.3.4.tar.xz",
+    "hash": "sha256-ireGGfbAXnFiCZ1SuoOwtdEaOYXMSwq/QRLZH4FcL2k="
   },
   "kmenuedit": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kmenuedit-6.3.3.tar.xz",
-    "hash": "sha256-piSYJG5u6trHXKXldvIm+NWsXUIxo6CgSQrrMUH8NA4="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kmenuedit-6.3.4.tar.xz",
+    "hash": "sha256-fp3RXpxcXtri2qN5Hlb7a1Ro4NerH/XM1YmCey7/m14="
   },
   "kpipewire": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kpipewire-6.3.3.tar.xz",
-    "hash": "sha256-X2SpLkhvA7/0dZC6C4C7FFpuO0sOf4ewLGoRCmors8M="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kpipewire-6.3.4.tar.xz",
+    "hash": "sha256-u/1Cc3tZaPvIVel0qmhznofM0ksKbiPXGvwOmKkRVFg="
   },
   "krdp": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/krdp-6.3.3.tar.xz",
-    "hash": "sha256-+x1V1zoGEl1S4EIiFKxPsfgB3hq4c5v75zP9ybs75rI="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/krdp-6.3.4.tar.xz",
+    "hash": "sha256-hLzwZovaFy46r/AQt7rCvRDfKJofRYq8213U5sUljLw="
   },
   "kscreen": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kscreen-6.3.3.tar.xz",
-    "hash": "sha256-WerUszuS13SASKzSOQiFK12KU/ZkqN1EGWmME8YsCgY="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kscreen-6.3.4.tar.xz",
+    "hash": "sha256-ma+Ey1uOFKiUXf/yDnrNQkXK6fHHzTEfPu6N0iwQCyU="
   },
   "kscreenlocker": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kscreenlocker-6.3.3.tar.xz",
-    "hash": "sha256-+sCeNIcWY7X+aKq/zfsRTY1ruPVVqgepXTLlXgxlavU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kscreenlocker-6.3.4.tar.xz",
+    "hash": "sha256-RmfvP6x91ECla0ryUb9aSn6EB17y1hbTSuM1hiTA6UY="
   },
   "ksshaskpass": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/ksshaskpass-6.3.3.tar.xz",
-    "hash": "sha256-NlmGRT1ovsG5JHfS6RxFzE/EgGkb/AK18wmtWfCUP+g="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/ksshaskpass-6.3.4.tar.xz",
+    "hash": "sha256-eTNB2xLPOOzs6ZjMu7aFhxvl5Qma5siGhyJ5QzolWZU="
   },
   "ksystemstats": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/ksystemstats-6.3.3.tar.xz",
-    "hash": "sha256-L7jCnFldxt+YMkZnbyjo7hxxBC2liPVzx7qi5ju99C4="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/ksystemstats-6.3.4.tar.xz",
+    "hash": "sha256-AABqk3DQOhEUwxqGnGwGdsRJOqw3FhON2a6omNDoU5U="
   },
   "kwallet-pam": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwallet-pam-6.3.3.tar.xz",
-    "hash": "sha256-Rt4mDWnev7DOLZAisCdSTTctWsV7ab2YnzOvu/gh45w="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kwallet-pam-6.3.4.tar.xz",
+    "hash": "sha256-164MW6pS3g+Kfc5gZRJFW5Qwej/Awh04ed/mMXVOowk="
   },
   "kwayland": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwayland-6.3.3.tar.xz",
-    "hash": "sha256-5iIeECGy1+aG03fiN4SnVG0UtS0kk31z7nxoZaKkDfo="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kwayland-6.3.4.tar.xz",
+    "hash": "sha256-qQhI1SOKt15wbJalNay+9REEQekv/J/JQzbGmh7faDU="
   },
   "kwayland-integration": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwayland-integration-6.3.3.tar.xz",
-    "hash": "sha256-CWnPuFAIe5Y6+5WqDoqBzix6LgMl9AjFdydSWf6t5sw="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kwayland-integration-6.3.4.tar.xz",
+    "hash": "sha256-RspZg1uMkk32FvMxwbM71weE3f39xQqz9LuLlE8E+P0="
   },
   "kwin": {
-    "version": "6.3.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwin-6.3.3.1.tar.xz",
-    "hash": "sha256-ExkWnEQp/4QzuqKJkaWG/Nqlf3h/kGrnqDSGKTMi17g="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kwin-6.3.4.tar.xz",
+    "hash": "sha256-50ph7MxdMkjb1iC2wsexdQE7Ff9Z4Xr3D4iu/AgkRaU="
   },
   "kwrited": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/kwrited-6.3.3.tar.xz",
-    "hash": "sha256-gJZ/yJbOgrZvG1IjzTAI80gintp+6Y92J1r/1kbNlUs="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/kwrited-6.3.4.tar.xz",
+    "hash": "sha256-97LL5Lt/eVURofeXJ7CFM5XyA0X66i5Nr9NKtEHJdbY="
   },
   "layer-shell-qt": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/layer-shell-qt-6.3.3.tar.xz",
-    "hash": "sha256-PH0chG30je8UcwVKhIUUE04hHqhmQY6pQd76EacHhj4="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/layer-shell-qt-6.3.4.tar.xz",
+    "hash": "sha256-+AyYP0jTq+/WaEzpP8ZzaM4gfyFgc01OETpBjGmiY0Y="
   },
   "libkscreen": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/libkscreen-6.3.3.tar.xz",
-    "hash": "sha256-aqjW/B3wZB0ga0wUbQ6dqdfw3xL3a34QeGFoadY2bKk="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/libkscreen-6.3.4.tar.xz",
+    "hash": "sha256-rO0VYBEVrL1ACcK8a9RFRW/CHB0Ebe4WQfIlIO657Dw="
   },
   "libksysguard": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/libksysguard-6.3.3.tar.xz",
-    "hash": "sha256-dNH0uosJKctLJX1nlxiCXG1QHwcd7QpRtQbqRnsdB70="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/libksysguard-6.3.4.tar.xz",
+    "hash": "sha256-BMHuixoXStX41vHi1C7rkwebLzhWuty4y1Ph+dfLFdw="
   },
   "libplasma": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/libplasma-6.3.3.tar.xz",
-    "hash": "sha256-x6+mSpzAWFFa+wbcsdP2R5BMLupAu65DVA+fAjFEiKw="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/libplasma-6.3.4.tar.xz",
+    "hash": "sha256-iAuXC5Ih+zknj06pKBRbCuTbNownObXayaad/NAA9fA="
   },
   "milou": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/milou-6.3.3.tar.xz",
-    "hash": "sha256-iGt4hTVw9cKA8E2AO1++itugCUTt3CZxbER4qbVoGIY="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/milou-6.3.4.tar.xz",
+    "hash": "sha256-rnvX0i5m5YgDT+Iac6qLN20jPoL0RHBwe3CMF3Hj/zc="
   },
   "ocean-sound-theme": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/ocean-sound-theme-6.3.3.tar.xz",
-    "hash": "sha256-5n5X1JjvqcN6bC6o+lZiP+oJ/JYWtRPFUXIkIIpmSqU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/ocean-sound-theme-6.3.4.tar.xz",
+    "hash": "sha256-BjF9rGZa7FhtIUEjesbImNQBxWWaTw2YVItrkBnEoew="
   },
   "oxygen": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/oxygen-6.3.3.tar.xz",
-    "hash": "sha256-h4ZSiWgE1SOChWKbf4Z8r55zZk93ayyD1bNAHU0aySU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/oxygen-6.3.4.tar.xz",
+    "hash": "sha256-KOJScPOI7Kg1f7DrC4RKib26L/+Fg3GhGiBux84rANw="
   },
   "oxygen-sounds": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/oxygen-sounds-6.3.3.tar.xz",
-    "hash": "sha256-SI1hicPqJcc1J7dMnmunu3TElFtsT1q0HEwcCfNGQ7o="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/oxygen-sounds-6.3.4.tar.xz",
+    "hash": "sha256-Sc7sE4ogFX1fFiXUdNYWxIzAUnBbEFnBdjyMFXmGIGU="
   },
   "plasma-activities": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-activities-6.3.3.tar.xz",
-    "hash": "sha256-rt2Ly7tSf2p9qD181yUGYIpIY5SAXZvwA3sviZ8LflM="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-activities-6.3.4.tar.xz",
+    "hash": "sha256-ZwpXGEOPDJFdprElo0+LRik7IvntvEvW8MzjcPPQ3QU="
   },
   "plasma-activities-stats": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-activities-stats-6.3.3.tar.xz",
-    "hash": "sha256-29nPIuP7nPcA081UoeGhGDy2Pwewotq2dERZv3INWwk="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-activities-stats-6.3.4.tar.xz",
+    "hash": "sha256-AUvT65g9yOEP9S7QL41JBWK50NYjkY6ScNnYSqWyi00="
   },
   "plasma-browser-integration": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-browser-integration-6.3.3.tar.xz",
-    "hash": "sha256-lH39+Jvc3luFnsy6TB+0XTs9Wat9dmwtesXGs0r0QWs="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-browser-integration-6.3.4.tar.xz",
+    "hash": "sha256-+MK5g9DJS4q5kKDiCvuUmw72nyubfhdktnatDEGh7XA="
   },
   "plasma-desktop": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-desktop-6.3.3.tar.xz",
-    "hash": "sha256-2E8lL417zUe8I2seMVSn7uDlO/JkC4lF7Bt/ZZy2rM0="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-desktop-6.3.4.tar.xz",
+    "hash": "sha256-2yTDxdTD4MEhS1GtaIq2A8LJ6064LZc72qrWdRmixX8="
   },
   "plasma-dialer": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-dialer-6.3.3.tar.xz",
-    "hash": "sha256-ftjKQKdhNzddBN9J7M0QDP141VihzLdkCGuSNpOBj7o="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-dialer-6.3.4.tar.xz",
+    "hash": "sha256-RWbaU0SNdmj+fQVvUiwNXxuyQCEOWrkIDKw9kdBFUHk="
   },
   "plasma-disks": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-disks-6.3.3.tar.xz",
-    "hash": "sha256-mRHsUXaxEGFwckunK1clTGlfhWYsHlpYuSDwHvzi+OI="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-disks-6.3.4.tar.xz",
+    "hash": "sha256-5YsW+z9hKftitPoQRlCaWaHVqVC9vEukTe/umODx3Uc="
   },
   "plasma-firewall": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-firewall-6.3.3.tar.xz",
-    "hash": "sha256-0nw5V7jxuwknn2WOAH+o0j0P7a7uuJL86qHfGujgUOc="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-firewall-6.3.4.tar.xz",
+    "hash": "sha256-npHbCUh7LtVewxZMZ0AlNRdexICsZInZyPI+AKb7xUc="
   },
   "plasma-integration": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-integration-6.3.3.tar.xz",
-    "hash": "sha256-N9GXs0V8cQvhT9LlF5hq9HuKZS8l0aYreFfazI6mqdw="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-integration-6.3.4.tar.xz",
+    "hash": "sha256-y4qgHkBlO24Pca02fLlXVrF3fqAnEiy2YcL/39QQkbc="
   },
   "plasma-mobile": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-mobile-6.3.3.tar.xz",
-    "hash": "sha256-p86lNhS1umLrGjoO3r3wfLnWDQYLnS318sdO4xh0Csg="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-mobile-6.3.4.tar.xz",
+    "hash": "sha256-uh7c4GRSmtynR/ASCbh26MRBzvRv+q1w3ou/Yx89VVk="
   },
   "plasma-nano": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-nano-6.3.3.tar.xz",
-    "hash": "sha256-i4TCFQvRgMXcLap8ChtDMjujYSFrhe+VWHc/l/8EnBY="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-nano-6.3.4.tar.xz",
+    "hash": "sha256-GOpIjK5v65G9MmxdspPDyZeF+39YO/nLD33NG/vg2iA="
   },
   "plasma-nm": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-nm-6.3.3.tar.xz",
-    "hash": "sha256-peqJKhJY9rA0qd8BfdhSdKluYEv6o+5ECc9UgShWVV8="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-nm-6.3.4.tar.xz",
+    "hash": "sha256-/crmRb4iaSciWqynG0/aEaQ63KFpmCtpya2AFsadoL0="
   },
   "plasma-pa": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-pa-6.3.3.tar.xz",
-    "hash": "sha256-DjRljtAx5d/jxuMIzxwnbtby7p8Efhux+wX8XGDk1aA="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-pa-6.3.4.tar.xz",
+    "hash": "sha256-K7lk4pt6N/Kls3h85XM0eprb+4ieuknJlAS+RE9em5k="
   },
   "plasma-sdk": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-sdk-6.3.3.tar.xz",
-    "hash": "sha256-cYgokkgigFQwnTwmiWPa0rS8SRr2gWgFrYzbDOKq+mU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-sdk-6.3.4.tar.xz",
+    "hash": "sha256-rqUu9ZBVUtUkLol00vngU0RXZGULwmO7DzXuQ6XLCcw="
   },
   "plasma-systemmonitor": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-systemmonitor-6.3.3.tar.xz",
-    "hash": "sha256-aEarIkVbPCUtB2/RL07F+QE21ItjpjoC8BClf+Hk2MM="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-systemmonitor-6.3.4.tar.xz",
+    "hash": "sha256-mdfEKRJoEXLjBJWPsdMwzsxs6V24oDNpU/8rTQxlrF0="
   },
   "plasma-thunderbolt": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-thunderbolt-6.3.3.tar.xz",
-    "hash": "sha256-iPYXjXGdvXWQ66oNgRUsCEwjmNk0/Venxy2RrEIiYYg="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-thunderbolt-6.3.4.tar.xz",
+    "hash": "sha256-RVZqA94SO5tHC7XzWlQqFuAF5OqD+tVzkcIc3DjUvLA="
   },
   "plasma-vault": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-vault-6.3.3.tar.xz",
-    "hash": "sha256-/V99ebz00U6jkjtUjujRfD7VYPOh/q55vrvW64x4YBE="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-vault-6.3.4.tar.xz",
+    "hash": "sha256-3nevdOCclTntz2MI7kXgKDCZBb6gjiT1/5hZd+n4bGI="
   },
   "plasma-welcome": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-welcome-6.3.3.tar.xz",
-    "hash": "sha256-/DQY7sxuUJdrKuyIGibH2zwUnzZMnz8pmNLktdY/D6Q="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-welcome-6.3.4.tar.xz",
+    "hash": "sha256-M9VS45jyFF+VGQVvmJ3gBmzI/cppYaMJ16Cs5tzvObM="
   },
   "plasma-workspace": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-workspace-6.3.3.tar.xz",
-    "hash": "sha256-O9cjiCwQirOh5PQeH2DDpVTr1ZvawHHWPjzh6TxglUI="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-workspace-6.3.4.tar.xz",
+    "hash": "sha256-hdmd0NijN1iZevAz0kxF7jmRUu/SyLfeC9OjT9HN0VU="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma-workspace-wallpapers-6.3.3.tar.xz",
-    "hash": "sha256-zBAXPoj4g6hHFp87ef0/jYmOpG5hVwdCjaBhysdHPuc="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma-workspace-wallpapers-6.3.4.tar.xz",
+    "hash": "sha256-yj1wSdqS3jvvtqkF1Cbjk0YPrPsJHfmE9q5h8O7KjEk="
   },
   "plasma5support": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plasma5support-6.3.3.tar.xz",
-    "hash": "sha256-IbkXE3UfQuAjXfKNDogAtqosxH/uasukxLSh+RXfpWM="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plasma5support-6.3.4.tar.xz",
+    "hash": "sha256-2lJ20B58JJtrkUQjWzp4IudKb59+/XkAUy+iHWREvYQ="
   },
   "plymouth-kcm": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/plymouth-kcm-6.3.3.tar.xz",
-    "hash": "sha256-a2Wtr1hMzDt5uc2Q9JfHYPCSXuCDSKpIPuAxpRe39WU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/plymouth-kcm-6.3.4.tar.xz",
+    "hash": "sha256-inZWgUAyPHbxG3E3F/fVr0juM9IW/Dne38lvgANozPY="
   },
   "polkit-kde-agent-1": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/polkit-kde-agent-1-6.3.3.tar.xz",
-    "hash": "sha256-fevbZKfPxL3QTpTpHzEm8/Jk7+e6KheBHI+LfVe55Ww="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/polkit-kde-agent-1-6.3.4.tar.xz",
+    "hash": "sha256-p5f24CSRovxg7aFKdeXnlrVlEzA8mbdGX9lkIn6YxM8="
   },
   "powerdevil": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/powerdevil-6.3.3.tar.xz",
-    "hash": "sha256-t58cK5Sg+VnawxmrzjV3/H8Y1XyHujCH8IurX5KdW3E="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/powerdevil-6.3.4.tar.xz",
+    "hash": "sha256-u4+zN/0hR5M5ZwdzCyK4+CITUpamsqwMKNd0CWqyK14="
   },
   "print-manager": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/print-manager-6.3.3.tar.xz",
-    "hash": "sha256-HHabPubM5Mq1DobPFDD8yqoE++DIbOROrR6UncOvoFg="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/print-manager-6.3.4.tar.xz",
+    "hash": "sha256-WzLVNcAgo4yAutlSoa2nZK0eog3F3Cu19KA0qcbHamE="
   },
   "qqc2-breeze-style": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/qqc2-breeze-style-6.3.3.tar.xz",
-    "hash": "sha256-1+lLc7N4rs+DGzQk8G3zSa5IRTatT6RzlRQGDEHKyGs="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/qqc2-breeze-style-6.3.4.tar.xz",
+    "hash": "sha256-7iCZSN6R4k5Bla/Q1ZRnLdgFpzREUxkWwq2PmfVR+cY="
   },
   "sddm-kcm": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/sddm-kcm-6.3.3.tar.xz",
-    "hash": "sha256-SbFzFiV8Ru4p2ftUlRkUQB1iua5KFm1mbGfrIneCBB0="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/sddm-kcm-6.3.4.tar.xz",
+    "hash": "sha256-bbqv39XYKT9t2QyGWUqXWo0cOvB/oHEQRKiq4supF0M="
   },
   "spacebar": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/spacebar-6.3.3.tar.xz",
-    "hash": "sha256-OzMr9KMfcpw++WiHBkyZnDBwFEBXgcTX6Za3ItFxXbQ="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/spacebar-6.3.4.tar.xz",
+    "hash": "sha256-/ht8VlG6q89YAEHPFhbt5K1DSuhPCDhGTpCC0eTx5jM="
   },
   "spectacle": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/spectacle-6.3.3.tar.xz",
-    "hash": "sha256-uM030HuK8ZPOUIwp9EtPHFypd53E2qv7FBtuCPOvPZo="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/spectacle-6.3.4.tar.xz",
+    "hash": "sha256-Uu6VTVnavl3Ho8xnsW1h7LOaEt1ZZhKGSO+/BLS6zPo="
   },
   "systemsettings": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/systemsettings-6.3.3.tar.xz",
-    "hash": "sha256-Ou6RvkkwQPOiI66FCfncHjsOWjII1LE7VUGsOGUpnSw="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/systemsettings-6.3.4.tar.xz",
+    "hash": "sha256-I0yhfQWl0JwVcOHZNf0D2i3UzlPFt1RbpDalatS574M="
   },
   "wacomtablet": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/wacomtablet-6.3.3.tar.xz",
-    "hash": "sha256-V4ApvOXBNrdu1Dye8fTXnMIlfkw7S2H3M4wAjciIp4Y="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/wacomtablet-6.3.4.tar.xz",
+    "hash": "sha256-kcV+ESlQcRpauBQq+Slfq9LEbqaYcFrpbewy3tn3W1Q="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.3.3",
-    "url": "mirror://kde/stable/plasma/6.3.3/xdg-desktop-portal-kde-6.3.3.tar.xz",
-    "hash": "sha256-tr8SSJVkki94F6MSgLIfcvbxBX0/RO0NPgmrtH2VgAU="
+    "version": "6.3.4",
+    "url": "mirror://kde/stable/plasma/6.3.4/xdg-desktop-portal-kde-6.3.4.tar.xz",
+    "hash": "sha256-WcYvZ50trHId1TfYOtMHXBKdB+EFbgpZIRf3EZefCCE="
   }
 }
\ No newline at end of file
