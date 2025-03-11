From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.3.2 -> 6.3.3
Date: Tue, 11 Mar 2025 16:05:23 +0000
Message-ID: <389013.patch.a280bb102c40@nixpkgs.nixlore.dev>
In-Reply-To: <389013@nixpkgs.nixlore.dev>
References: <389013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389013/commits/a280bb102c4074fb6b2093c79fbff71a71c1ba77
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 402 ++++++++++++-------------
 pkgs/kde/plasma/kwin/default.nix       |  15 +-
 2 files changed, 204 insertions(+), 213 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 98a5e11dd3b0..438f8c144d3c 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,337 +1,337 @@
 {
   "bluedevil": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/bluedevil-6.3.2.tar.xz",
-    "hash": "sha256-XFoCo6+nYE/qkjGVLH7tDMtmXFnbe3KaQM4a0ujpPTM="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/bluedevil-6.3.3.tar.xz",
+    "hash": "sha256-Bgzs7agWneY2/fTIYVGo/WgwcZVqQXYcbjibN7xGpeo="
   },
   "breeze": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/breeze-6.3.2.tar.xz",
-    "hash": "sha256-BlzzlxUq4aPyTo/Dqg4V+kBTX8RXbUM6i/OiOgPqX5o="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/breeze-6.3.3.tar.xz",
+    "hash": "sha256-4HyV4m3rACpLbzQi/Hy4vW3x1gpVBkyS6bF/9aiXluQ="
   },
   "breeze-grub": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/breeze-grub-6.3.2.tar.xz",
-    "hash": "sha256-zg/UnSAfk/Lgy42VsI4aBs6d36fb0jJ2J6DocvT1vLk="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/breeze-grub-6.3.3.tar.xz",
+    "hash": "sha256-p/zV3SLC0ahjUqN8JNvMl4GP1sAyuW7AVdXxgiyShU0="
   },
   "breeze-gtk": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/breeze-gtk-6.3.2.tar.xz",
-    "hash": "sha256-LbFRXEY+skhKSyabe4K5Yq6u5teztbIrpBQds/e3hdI="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/breeze-gtk-6.3.3.tar.xz",
+    "hash": "sha256-h0tztP9NjX/eXJTfMD27O6uX3hF+4h7QXpWXEhmSw8M="
   },
   "breeze-plymouth": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/breeze-plymouth-6.3.2.tar.xz",
-    "hash": "sha256-GdXFMsuohXsrolc972L8qzwPFq2fQfEcrZS7TjtuIpw="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/breeze-plymouth-6.3.3.tar.xz",
+    "hash": "sha256-AoXZfFrtT2kNO5NjcC5z1pDHodhrAD6RwWXB+qzXtl8="
   },
   "discover": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/discover-6.3.2.tar.xz",
-    "hash": "sha256-9Gsz/ZF/BzaLmyrOMmdiiI3hj6L7RRY2PCpTzUx+q50="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/discover-6.3.3.tar.xz",
+    "hash": "sha256-3imtfpFOm70wo0ZiIvlUJElYOHGv6FasoAcUCc9cWG0="
   },
   "drkonqi": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/drkonqi-6.3.2.tar.xz",
-    "hash": "sha256-05eshUn9LilM+TLUuOEF39ut+LPfNOwbD5FknzD6kws="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/drkonqi-6.3.3.tar.xz",
+    "hash": "sha256-H7llXwtpcy+kwVa0MydX4MHy/RAHEHTP9bkbIQd1s74="
   },
   "flatpak-kcm": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/flatpak-kcm-6.3.2.tar.xz",
-    "hash": "sha256-F6ppAyRa1JjlUrIzoTfPMkH/HeAbLPIYVlN1VUarKL8="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/flatpak-kcm-6.3.3.tar.xz",
+    "hash": "sha256-fVqTKHOKTozzOUF7qmPyuUG1FH5Q1g2fEc9A0+ydppU="
   },
   "kactivitymanagerd": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kactivitymanagerd-6.3.2.tar.xz",
-    "hash": "sha256-zyGZ+Z9WPLB0LiL6WTy+flsKg3PKZeM6I0RxsRVwfWs="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kactivitymanagerd-6.3.3.tar.xz",
+    "hash": "sha256-9mi+CY9NaODXJ/Kj/NZuC1Ik7q3NzuePwYh/dEeAiP0="
   },
   "kde-cli-tools": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kde-cli-tools-6.3.2.tar.xz",
-    "hash": "sha256-NOie/somFeqIGVdaHDWVxbsrNOCIGUPMi2FmdaPXwAU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kde-cli-tools-6.3.3.tar.xz",
+    "hash": "sha256-Ze5koaYYC60A8/AB68jRcFJusSUB9bLLTiih87zyZkQ="
   },
   "kde-gtk-config": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kde-gtk-config-6.3.2.tar.xz",
-    "hash": "sha256-BKFbFN3Yl/FBzlpMAW8znKb6DzFn69aUGVNgBN8aD9c="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kde-gtk-config-6.3.3.tar.xz",
+    "hash": "sha256-/S0iSanMMYhJrnkCAlO/NxDG0LTmx9IIji5j0cMP8u4="
   },
   "kdecoration": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kdecoration-6.3.2.tar.xz",
-    "hash": "sha256-pvDdizQcrpeaKBbFoNh7KGFI5BAmcXotUSmAWW8frSs="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kdecoration-6.3.3.tar.xz",
+    "hash": "sha256-ZWcrm9ANHC0Y/wKLAo64BUvEdtZF4lr6fcKK3UMB4Qs="
   },
   "kdeplasma-addons": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kdeplasma-addons-6.3.2.tar.xz",
-    "hash": "sha256-qptEe78X2fdLKJ6JhAh638iG7sVFdlFALhrmH/8nOjI="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kdeplasma-addons-6.3.3.tar.xz",
+    "hash": "sha256-Vfj/DfWSHUhUnNWb7ZGunoV1sZADEIn4CXK5RBuA1zM="
   },
   "kgamma": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kgamma-6.3.2.tar.xz",
-    "hash": "sha256-9clEakSyjHRy94e9MhBAeNUfeVnvVshsTSwZXzVSyQE="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kgamma-6.3.3.tar.xz",
+    "hash": "sha256-xmK6pGoSr/T6qYGJ2UKC0c4HMfyw6CESwgGaPZPg4MU="
   },
   "kglobalacceld": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kglobalacceld-6.3.2.tar.xz",
-    "hash": "sha256-oyY+Qvt07wh9Jjolx+OlWpYIciYtu0rPzyNRSjaGtBk="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kglobalacceld-6.3.3.tar.xz",
+    "hash": "sha256-+MVCTtK4HXmgFaFoyRFuJREmmNvK0cBJBzcpdSYANWE="
   },
   "kinfocenter": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kinfocenter-6.3.2.tar.xz",
-    "hash": "sha256-ySaeUMRR/XuIC4EBO9vc3ewUuiTm8LXZX9A1vSbqxes="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kinfocenter-6.3.3.tar.xz",
+    "hash": "sha256-JhguIV5VtPOrYOmAu65dCxpnlUBtEZAe0zgi6EgS7qI="
   },
   "kmenuedit": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kmenuedit-6.3.2.tar.xz",
-    "hash": "sha256-Qj/29MiHhBskhtIBwEdVke5G+B+ud7xCrK1/BiOgpIY="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kmenuedit-6.3.3.tar.xz",
+    "hash": "sha256-piSYJG5u6trHXKXldvIm+NWsXUIxo6CgSQrrMUH8NA4="
   },
   "kpipewire": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kpipewire-6.3.2.tar.xz",
-    "hash": "sha256-tfrOBwUuDsHbIeMbrjJD1jdjFveL4Gx32dW+W2sAHcQ="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kpipewire-6.3.3.tar.xz",
+    "hash": "sha256-X2SpLkhvA7/0dZC6C4C7FFpuO0sOf4ewLGoRCmors8M="
   },
   "krdp": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/krdp-6.3.2.tar.xz",
-    "hash": "sha256-8YOE/nUH9I6W2sbnmiW2evRTLcRpw9evOv5uGacEK7M="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/krdp-6.3.3.tar.xz",
+    "hash": "sha256-+x1V1zoGEl1S4EIiFKxPsfgB3hq4c5v75zP9ybs75rI="
   },
   "kscreen": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kscreen-6.3.2.tar.xz",
-    "hash": "sha256-t1o93CWyh99vYfWv36DFYUYPhounl+LeQjMvSbxjgx4="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kscreen-6.3.3.tar.xz",
+    "hash": "sha256-WerUszuS13SASKzSOQiFK12KU/ZkqN1EGWmME8YsCgY="
   },
   "kscreenlocker": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kscreenlocker-6.3.2.tar.xz",
-    "hash": "sha256-HGFMKH7rDX650p266FZ2HYLFfDgP1xbQQtumN5Sqgt4="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kscreenlocker-6.3.3.tar.xz",
+    "hash": "sha256-+sCeNIcWY7X+aKq/zfsRTY1ruPVVqgepXTLlXgxlavU="
   },
   "ksshaskpass": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/ksshaskpass-6.3.2.tar.xz",
-    "hash": "sha256-Pt5PYiwkJ3mi6AoJU/I5ZmWEe4f2kf4eYFSNMRoIRlk="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/ksshaskpass-6.3.3.tar.xz",
+    "hash": "sha256-NlmGRT1ovsG5JHfS6RxFzE/EgGkb/AK18wmtWfCUP+g="
   },
   "ksystemstats": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/ksystemstats-6.3.2.tar.xz",
-    "hash": "sha256-yqQodwGfM89ZfqE1Dnw9GxY6ENt/EAISk6fHmzXdYAM="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/ksystemstats-6.3.3.tar.xz",
+    "hash": "sha256-L7jCnFldxt+YMkZnbyjo7hxxBC2liPVzx7qi5ju99C4="
   },
   "kwallet-pam": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwallet-pam-6.3.2.tar.xz",
-    "hash": "sha256-l01jJ7QR0XcP82KCkUeY14/MmgYwIdsbZ3TvoYZ/y3o="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwallet-pam-6.3.3.tar.xz",
+    "hash": "sha256-Rt4mDWnev7DOLZAisCdSTTctWsV7ab2YnzOvu/gh45w="
   },
   "kwayland": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwayland-6.3.2.tar.xz",
-    "hash": "sha256-bmyHe35vABp3F8OwK1OQW8kgpbdtyyT6gbGjO8NbhuM="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwayland-6.3.3.tar.xz",
+    "hash": "sha256-5iIeECGy1+aG03fiN4SnVG0UtS0kk31z7nxoZaKkDfo="
   },
   "kwayland-integration": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwayland-integration-6.3.2.tar.xz",
-    "hash": "sha256-rsrHJm3HkTqxBMaweOWluLpZkRgfDjsRSwnj1/+tOhQ="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwayland-integration-6.3.3.tar.xz",
+    "hash": "sha256-CWnPuFAIe5Y6+5WqDoqBzix6LgMl9AjFdydSWf6t5sw="
   },
   "kwin": {
-    "version": "6.3.2.1",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwin-6.3.2.1.tar.xz",
-    "hash": "sha256-5hI+2isf2fZbNgYf2s+WI0Bo0eJPp6M1Ioj01RsvxMI="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwin-6.3.3.tar.xz",
+    "hash": "sha256-tyf7kWRrLrukNK+D0F4EESe4ruTeMerMHKz5BAXIti8="
   },
   "kwrited": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwrited-6.3.2.tar.xz",
-    "hash": "sha256-BBxFpc9pvTQ3vnlemCvfn1W0924dJ4WKEWqzGZQP67E="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/kwrited-6.3.3.tar.xz",
+    "hash": "sha256-gJZ/yJbOgrZvG1IjzTAI80gintp+6Y92J1r/1kbNlUs="
   },
   "layer-shell-qt": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/layer-shell-qt-6.3.2.tar.xz",
-    "hash": "sha256-oOxyuozWpr03y8GFE14D1kg1zBEjZMCgWk7aNg7CFQA="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/layer-shell-qt-6.3.3.tar.xz",
+    "hash": "sha256-PH0chG30je8UcwVKhIUUE04hHqhmQY6pQd76EacHhj4="
   },
   "libkscreen": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/libkscreen-6.3.2.tar.xz",
-    "hash": "sha256-+JPRcfvWxP2kOUGiQohe1umr5371Kv7Mr28Pxw6llOI="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/libkscreen-6.3.3.tar.xz",
+    "hash": "sha256-aqjW/B3wZB0ga0wUbQ6dqdfw3xL3a34QeGFoadY2bKk="
   },
   "libksysguard": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/libksysguard-6.3.2.tar.xz",
-    "hash": "sha256-EzI/aHhD8+TzfyYKn5DuOkd93pyx8D5qXl9FXqiK1ZU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/libksysguard-6.3.3.tar.xz",
+    "hash": "sha256-dNH0uosJKctLJX1nlxiCXG1QHwcd7QpRtQbqRnsdB70="
   },
   "libplasma": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/libplasma-6.3.2.tar.xz",
-    "hash": "sha256-/5UAl2fsnXPsSC/B5aDJAkuCJ6JHj543Glcs1rDlpK4="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/libplasma-6.3.3.tar.xz",
+    "hash": "sha256-x6+mSpzAWFFa+wbcsdP2R5BMLupAu65DVA+fAjFEiKw="
   },
   "milou": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/milou-6.3.2.tar.xz",
-    "hash": "sha256-zDSNHUUZmsMU45B1B73r/ipf8C8J9TFkcg/RwlokGZg="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/milou-6.3.3.tar.xz",
+    "hash": "sha256-iGt4hTVw9cKA8E2AO1++itugCUTt3CZxbER4qbVoGIY="
   },
   "ocean-sound-theme": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/ocean-sound-theme-6.3.2.tar.xz",
-    "hash": "sha256-RzE0iknWCHii6PJU+gGkswR1A2uWwjA14yXyPAyw+Gw="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/ocean-sound-theme-6.3.3.tar.xz",
+    "hash": "sha256-5n5X1JjvqcN6bC6o+lZiP+oJ/JYWtRPFUXIkIIpmSqU="
   },
   "oxygen": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/oxygen-6.3.2.tar.xz",
-    "hash": "sha256-SSHY9uaZLzQW7jF2WRariC7hwtICIPvFLpxaDsTCGco="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/oxygen-6.3.3.tar.xz",
+    "hash": "sha256-h4ZSiWgE1SOChWKbf4Z8r55zZk93ayyD1bNAHU0aySU="
   },
   "oxygen-sounds": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/oxygen-sounds-6.3.2.tar.xz",
-    "hash": "sha256-FRe0lUmKQG8oqssNu0zj91qSNgDuGSQnJmy6C1MvYKA="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/oxygen-sounds-6.3.3.tar.xz",
+    "hash": "sha256-SI1hicPqJcc1J7dMnmunu3TElFtsT1q0HEwcCfNGQ7o="
   },
   "plasma-activities": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-activities-6.3.2.tar.xz",
-    "hash": "sha256-miAwDzCtnXhcHiCxKyD+AlnoOUe1UNEOpjqx+R8d1nU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-activities-6.3.3.tar.xz",
+    "hash": "sha256-rt2Ly7tSf2p9qD181yUGYIpIY5SAXZvwA3sviZ8LflM="
   },
   "plasma-activities-stats": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-activities-stats-6.3.2.tar.xz",
-    "hash": "sha256-AZ9DGxUOz97P6yw5ToRVGlP5AdVr5MxLn8VpjAkUcJU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-activities-stats-6.3.3.tar.xz",
+    "hash": "sha256-29nPIuP7nPcA081UoeGhGDy2Pwewotq2dERZv3INWwk="
   },
   "plasma-browser-integration": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-browser-integration-6.3.2.tar.xz",
-    "hash": "sha256-FRR06czpNigthBJIP5nlJsXxmaMEiFFcYaImEnd1eO8="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-browser-integration-6.3.3.tar.xz",
+    "hash": "sha256-lH39+Jvc3luFnsy6TB+0XTs9Wat9dmwtesXGs0r0QWs="
   },
   "plasma-desktop": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-desktop-6.3.2.tar.xz",
-    "hash": "sha256-Xd6tBlYj5lFwW4iYrGEkwszcDP60eiwTaKl9L9K/akg="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-desktop-6.3.3.tar.xz",
+    "hash": "sha256-2E8lL417zUe8I2seMVSn7uDlO/JkC4lF7Bt/ZZy2rM0="
   },
   "plasma-dialer": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-dialer-6.3.2.tar.xz",
-    "hash": "sha256-u9VpmwV9iW7f6voQQsJVfXsH30RmWb4yI725PwSqcnc="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-dialer-6.3.3.tar.xz",
+    "hash": "sha256-ftjKQKdhNzddBN9J7M0QDP141VihzLdkCGuSNpOBj7o="
   },
   "plasma-disks": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-disks-6.3.2.tar.xz",
-    "hash": "sha256-NtpuEA+YgYbVdAEOWCvqCYZKzkvmJB0n8dUlsrNJ4oc="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-disks-6.3.3.tar.xz",
+    "hash": "sha256-mRHsUXaxEGFwckunK1clTGlfhWYsHlpYuSDwHvzi+OI="
   },
   "plasma-firewall": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-firewall-6.3.2.tar.xz",
-    "hash": "sha256-7Npq6lqIeT4LX/eKzRbaL7nMT7GtukMmmZaLAuFcpNQ="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-firewall-6.3.3.tar.xz",
+    "hash": "sha256-0nw5V7jxuwknn2WOAH+o0j0P7a7uuJL86qHfGujgUOc="
   },
   "plasma-integration": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-integration-6.3.2.tar.xz",
-    "hash": "sha256-iGhNbUp/6mUA9zsQCginZXFVH+SKyXPQQNXiwhHlKGA="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-integration-6.3.3.tar.xz",
+    "hash": "sha256-N9GXs0V8cQvhT9LlF5hq9HuKZS8l0aYreFfazI6mqdw="
   },
   "plasma-mobile": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-mobile-6.3.2.tar.xz",
-    "hash": "sha256-xVf2Y4oxke9UG+7v5o4orYQfVe1WCvzYD4vn0y+w/Pw="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-mobile-6.3.3.tar.xz",
+    "hash": "sha256-p86lNhS1umLrGjoO3r3wfLnWDQYLnS318sdO4xh0Csg="
   },
   "plasma-nano": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-nano-6.3.2.tar.xz",
-    "hash": "sha256-hCtHj2Zt2CUXiCQIaI2j2Y4lA5x0yK9aqtEZqCCAkX4="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-nano-6.3.3.tar.xz",
+    "hash": "sha256-i4TCFQvRgMXcLap8ChtDMjujYSFrhe+VWHc/l/8EnBY="
   },
   "plasma-nm": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-nm-6.3.2.tar.xz",
-    "hash": "sha256-uukK2N7M9ASJIhuuZI49g+ZwMOA4fbzlXtn7OvTsvrY="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-nm-6.3.3.tar.xz",
+    "hash": "sha256-peqJKhJY9rA0qd8BfdhSdKluYEv6o+5ECc9UgShWVV8="
   },
   "plasma-pa": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-pa-6.3.2.tar.xz",
-    "hash": "sha256-W65TRQ0bXRiHgXSeq1WCc1FMfrjl04fgiEieXbikBbY="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-pa-6.3.3.tar.xz",
+    "hash": "sha256-DjRljtAx5d/jxuMIzxwnbtby7p8Efhux+wX8XGDk1aA="
   },
   "plasma-sdk": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-sdk-6.3.2.tar.xz",
-    "hash": "sha256-oajdRw3V8/RzS5rPGlbRZ445/ntRXtoBScuRMHugoUU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-sdk-6.3.3.tar.xz",
+    "hash": "sha256-cYgokkgigFQwnTwmiWPa0rS8SRr2gWgFrYzbDOKq+mU="
   },
   "plasma-systemmonitor": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-systemmonitor-6.3.2.tar.xz",
-    "hash": "sha256-B4oTjqb+oLPk1JbepLD1PDCVTYWR+UmP1/gwWOI8HSI="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-systemmonitor-6.3.3.tar.xz",
+    "hash": "sha256-aEarIkVbPCUtB2/RL07F+QE21ItjpjoC8BClf+Hk2MM="
   },
   "plasma-thunderbolt": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-thunderbolt-6.3.2.tar.xz",
-    "hash": "sha256-Y5EaRXfSwzVhSQ02jN5kT53vn/mpzLNlgykPHP8ViXc="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-thunderbolt-6.3.3.tar.xz",
+    "hash": "sha256-iPYXjXGdvXWQ66oNgRUsCEwjmNk0/Venxy2RrEIiYYg="
   },
   "plasma-vault": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-vault-6.3.2.tar.xz",
-    "hash": "sha256-/Z29Pet2m/z7MP3q6ADHBs9IX7VERzdDvJiw6Id3DFM="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-vault-6.3.3.tar.xz",
+    "hash": "sha256-/V99ebz00U6jkjtUjujRfD7VYPOh/q55vrvW64x4YBE="
   },
   "plasma-welcome": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-welcome-6.3.2.tar.xz",
-    "hash": "sha256-KA+X9HuXCjdi8Whjd+MnMnmg0UIykLvjkT0GzQEMilo="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-welcome-6.3.3.tar.xz",
+    "hash": "sha256-/DQY7sxuUJdrKuyIGibH2zwUnzZMnz8pmNLktdY/D6Q="
   },
   "plasma-workspace": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-workspace-6.3.2.tar.xz",
-    "hash": "sha256-8/AKsDgv7mu9JLuARpHl8NU0EPocbvspSFC5CbnB5Jk="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-workspace-6.3.3.tar.xz",
+    "hash": "sha256-O9cjiCwQirOh5PQeH2DDpVTr1ZvawHHWPjzh6TxglUI="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma-workspace-wallpapers-6.3.2.tar.xz",
-    "hash": "sha256-PCT5n3V6xwAHU9vNwxCP2s5Cm9Dg0fFphwhJv3XBhYU="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma-workspace-wallpapers-6.3.3.tar.xz",
+    "hash": "sha256-zBAXPoj4g6hHFp87ef0/jYmOpG5hVwdCjaBhysdHPuc="
   },
   "plasma5support": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plasma5support-6.3.2.tar.xz",
-    "hash": "sha256-LI+uLoc3NlbUU1RB7wke3/gNXdW5qQXlPad4cVMTJto="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plasma5support-6.3.3.tar.xz",
+    "hash": "sha256-IbkXE3UfQuAjXfKNDogAtqosxH/uasukxLSh+RXfpWM="
   },
   "plymouth-kcm": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/plymouth-kcm-6.3.2.tar.xz",
-    "hash": "sha256-o8wuXxLrEzwcIFFNhfq5OmHf3VykxpCIqqY6bBcISQo="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/plymouth-kcm-6.3.3.tar.xz",
+    "hash": "sha256-a2Wtr1hMzDt5uc2Q9JfHYPCSXuCDSKpIPuAxpRe39WU="
   },
   "polkit-kde-agent-1": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/polkit-kde-agent-1-6.3.2.tar.xz",
-    "hash": "sha256-ufoEftFgZvh6y44HzSimagS5qbvmlrGZWxkRLLOfnow="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/polkit-kde-agent-1-6.3.3.tar.xz",
+    "hash": "sha256-fevbZKfPxL3QTpTpHzEm8/Jk7+e6KheBHI+LfVe55Ww="
   },
   "powerdevil": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/powerdevil-6.3.2.tar.xz",
-    "hash": "sha256-24WOhTm34ryfluijUYaDN3KEuVJ1sOaGF3+ysMJEUns="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/powerdevil-6.3.3.tar.xz",
+    "hash": "sha256-t58cK5Sg+VnawxmrzjV3/H8Y1XyHujCH8IurX5KdW3E="
   },
   "print-manager": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/print-manager-6.3.2.tar.xz",
-    "hash": "sha256-LMG9d/iB5fyzD/yxt7er7gLkqU5upSaQmMbGDbPgAoA="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/print-manager-6.3.3.tar.xz",
+    "hash": "sha256-HHabPubM5Mq1DobPFDD8yqoE++DIbOROrR6UncOvoFg="
   },
   "qqc2-breeze-style": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/qqc2-breeze-style-6.3.2.tar.xz",
-    "hash": "sha256-CXSqsi0owRUNsiQef+HTMF5TSpea5tqq+iSoDmpa4iQ="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/qqc2-breeze-style-6.3.3.tar.xz",
+    "hash": "sha256-1+lLc7N4rs+DGzQk8G3zSa5IRTatT6RzlRQGDEHKyGs="
   },
   "sddm-kcm": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/sddm-kcm-6.3.2.tar.xz",
-    "hash": "sha256-7ONNb/RIWlH5/6lencPIeBHmCwblJ7GE+57FkI6eRFA="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/sddm-kcm-6.3.3.tar.xz",
+    "hash": "sha256-SbFzFiV8Ru4p2ftUlRkUQB1iua5KFm1mbGfrIneCBB0="
   },
   "spacebar": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/spacebar-6.3.2.tar.xz",
-    "hash": "sha256-3x0z66tQHvS/ZY1MiUqHDD/mSL2DbF/F7iBYfN4JPO4="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/spacebar-6.3.3.tar.xz",
+    "hash": "sha256-OzMr9KMfcpw++WiHBkyZnDBwFEBXgcTX6Za3ItFxXbQ="
   },
   "spectacle": {
-    "version": "6.3.2.1",
-    "url": "mirror://kde/stable/plasma/6.3.2/spectacle-6.3.2.1.tar.xz",
-    "hash": "sha256-SBwlsYNLYKagv/43Bqo+JQCafTWZXLN3hH86luh1d0s="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/spectacle-6.3.3.tar.xz",
+    "hash": "sha256-uM030HuK8ZPOUIwp9EtPHFypd53E2qv7FBtuCPOvPZo="
   },
   "systemsettings": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/systemsettings-6.3.2.tar.xz",
-    "hash": "sha256-JPiN7hbV0LO1Gsiyy8LkYSV/46nK4rcIMeQi90BHa60="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/systemsettings-6.3.3.tar.xz",
+    "hash": "sha256-Ou6RvkkwQPOiI66FCfncHjsOWjII1LE7VUGsOGUpnSw="
   },
   "wacomtablet": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/wacomtablet-6.3.2.tar.xz",
-    "hash": "sha256-KbruzkQA87ETap1ecSYXXPVgCluHw3xZoWtsRhG9NHY="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/wacomtablet-6.3.3.tar.xz",
+    "hash": "sha256-V4ApvOXBNrdu1Dye8fTXnMIlfkw7S2H3M4wAjciIp4Y="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/xdg-desktop-portal-kde-6.3.2.tar.xz",
-    "hash": "sha256-zfedjgLZvplekbjU0xfgNEECdTXo/J7nRuuFD8B2A0E="
+    "version": "6.3.3",
+    "url": "mirror://kde/stable/plasma/6.3.3/xdg-desktop-portal-kde-6.3.3.tar.xz",
+    "hash": "sha256-tr8SSJVkki94F6MSgLIfcvbxBX0/RO0NPgmrtH2VgAU="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index c8da5a8b6fd3..752c32ea4d87 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  fetchpatch,
   pkg-config,
   qtquick3d,
   qtsensors,
@@ -30,21 +29,13 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
-
-    # Backport fix for crashes with multiple displays as recommended by upstream
-    # FIXME: remove in 6.3.3
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/bb263454548f65796e249adcf374aaebdc5e2db6.patch";
-      hash = "sha256-BsQq42LRilz9YZyfisNChBEQcf1YXeBNCiF3ASVXmug=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/e652bdd3118fa55563caf0125deb0999f5ebd503.patch";
-      hash = "sha256-4WnyyucIawsFqqSYRT8uY+a1GSDhjtGoqaxEu0o4Il4=";
-    })
   ];
 
   postPatch = ''
     patchShebangs src/plugins/strip-effect-metadata.py
+
+    # FIXME: remove this when fixed upstream
+    substituteInPlace CMakeLists.txt --replace-fail 'set(PROJECT_VERSION "6.3.2")' 'set(PROJECT_VERSION "6.3.3")'
   '';
 
   # TZDIR may be unset when running through the kwin_wayland wrapper,
