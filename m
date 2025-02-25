From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.3.1 -> 6.3.2
Date: Tue, 25 Feb 2025 18:19:03 +0000
Message-ID: <385078.patch.c86cd8156fe3@nixpkgs.nixlore.dev>
In-Reply-To: <385078@nixpkgs.nixlore.dev>
References: <385078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385078/commits/c86cd8156fe32dd29f7807576a1a9fe08b7e2783
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 402 ++++++++++++-------------
 1 file changed, 201 insertions(+), 201 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index fa0a9437ff7f..ec65aa4f3151 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,337 +1,337 @@
 {
   "bluedevil": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/bluedevil-6.3.1.tar.xz",
-    "hash": "sha256-qRNYzGSs6s6Sc8KTnOMlyROu7f6Jb1NYHJ7ECHJY/6s="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/bluedevil-6.3.2.tar.xz",
+    "hash": "sha256-XFoCo6+nYE/qkjGVLH7tDMtmXFnbe3KaQM4a0ujpPTM="
   },
   "breeze": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/breeze-6.3.1.tar.xz",
-    "hash": "sha256-LHP1WTyXZh/CX7GveqApzbv5N0y4QrA2tVPAvMSZlRw="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/breeze-6.3.2.tar.xz",
+    "hash": "sha256-BlzzlxUq4aPyTo/Dqg4V+kBTX8RXbUM6i/OiOgPqX5o="
   },
   "breeze-grub": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/breeze-grub-6.3.1.tar.xz",
-    "hash": "sha256-coKBDmb3kZouawD3JVqke8l1ObzY8Jmj+IYhxbBqA/s="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/breeze-grub-6.3.2.tar.xz",
+    "hash": "sha256-zg/UnSAfk/Lgy42VsI4aBs6d36fb0jJ2J6DocvT1vLk="
   },
   "breeze-gtk": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/breeze-gtk-6.3.1.tar.xz",
-    "hash": "sha256-QMpeQYixJ6p2L8SXKicHQcMvbOsYScQd9WkrjE4qJ6U="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/breeze-gtk-6.3.2.tar.xz",
+    "hash": "sha256-LbFRXEY+skhKSyabe4K5Yq6u5teztbIrpBQds/e3hdI="
   },
   "breeze-plymouth": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/breeze-plymouth-6.3.1.tar.xz",
-    "hash": "sha256-Gd4ZnckVgpspWoN9FD92Y4VUgh/GYm+vmUHAEWDXTg4="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/breeze-plymouth-6.3.2.tar.xz",
+    "hash": "sha256-GdXFMsuohXsrolc972L8qzwPFq2fQfEcrZS7TjtuIpw="
   },
   "discover": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/discover-6.3.1.tar.xz",
-    "hash": "sha256-RKgnKj/JEiaNiyRh/tbnGT4OZtJ4WO1bus0LjlMZpxg="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/discover-6.3.2.tar.xz",
+    "hash": "sha256-9Gsz/ZF/BzaLmyrOMmdiiI3hj6L7RRY2PCpTzUx+q50="
   },
   "drkonqi": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/drkonqi-6.3.1.tar.xz",
-    "hash": "sha256-01sur6jzbogJxHrMlh4b5PhTSLZVF4wkzXLckSbWj5c="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/drkonqi-6.3.2.tar.xz",
+    "hash": "sha256-05eshUn9LilM+TLUuOEF39ut+LPfNOwbD5FknzD6kws="
   },
   "flatpak-kcm": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/flatpak-kcm-6.3.1.tar.xz",
-    "hash": "sha256-zmVSFjhLPODKYh/xz7gUe3TMv7r+cwZOYHwU08aSSYU="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/flatpak-kcm-6.3.2.tar.xz",
+    "hash": "sha256-F6ppAyRa1JjlUrIzoTfPMkH/HeAbLPIYVlN1VUarKL8="
   },
   "kactivitymanagerd": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kactivitymanagerd-6.3.1.tar.xz",
-    "hash": "sha256-tDX7BE9mZIt8l2l5y7jeFWf846UR6E1hJ20WNxGc3qQ="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kactivitymanagerd-6.3.2.tar.xz",
+    "hash": "sha256-zyGZ+Z9WPLB0LiL6WTy+flsKg3PKZeM6I0RxsRVwfWs="
   },
   "kde-cli-tools": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kde-cli-tools-6.3.1.tar.xz",
-    "hash": "sha256-MvjUlbbKSwmNIoXpRyEcAZXuVTsYfeeSyirUoLA8upA="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kde-cli-tools-6.3.2.tar.xz",
+    "hash": "sha256-NOie/somFeqIGVdaHDWVxbsrNOCIGUPMi2FmdaPXwAU="
   },
   "kde-gtk-config": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kde-gtk-config-6.3.1.tar.xz",
-    "hash": "sha256-45cnMqaWl2csiTPeoh/cMohbKKRwcbvP2HkScNWC1io="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kde-gtk-config-6.3.2.tar.xz",
+    "hash": "sha256-BKFbFN3Yl/FBzlpMAW8znKb6DzFn69aUGVNgBN8aD9c="
   },
   "kdecoration": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kdecoration-6.3.1.tar.xz",
-    "hash": "sha256-Ct+xvI7dkHqLOdiQjd9May0WvAMdMFsYw74QQZJiHUg="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kdecoration-6.3.2.tar.xz",
+    "hash": "sha256-pvDdizQcrpeaKBbFoNh7KGFI5BAmcXotUSmAWW8frSs="
   },
   "kdeplasma-addons": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kdeplasma-addons-6.3.1.tar.xz",
-    "hash": "sha256-aWzrQArHNGazMpcepOcPwLkT1w8YlDECiuS9HbIBBYo="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kdeplasma-addons-6.3.2.tar.xz",
+    "hash": "sha256-qptEe78X2fdLKJ6JhAh638iG7sVFdlFALhrmH/8nOjI="
   },
   "kgamma": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kgamma-6.3.1.tar.xz",
-    "hash": "sha256-Tcj6WvP0ANV2HRMzycebZqJQdgF2TE3mSqe8XhOcDHQ="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kgamma-6.3.2.tar.xz",
+    "hash": "sha256-9clEakSyjHRy94e9MhBAeNUfeVnvVshsTSwZXzVSyQE="
   },
   "kglobalacceld": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kglobalacceld-6.3.1.tar.xz",
-    "hash": "sha256-3cy7KJyr1on6srWuyxQ+kg+Xw6RE+A8/nEDbmb1GcYo="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kglobalacceld-6.3.2.tar.xz",
+    "hash": "sha256-oyY+Qvt07wh9Jjolx+OlWpYIciYtu0rPzyNRSjaGtBk="
   },
   "kinfocenter": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kinfocenter-6.3.1.tar.xz",
-    "hash": "sha256-g3C63bXjiXacZRA9cQWs+tFaE7wSyY/jUakTJk/4WHw="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kinfocenter-6.3.2.tar.xz",
+    "hash": "sha256-ySaeUMRR/XuIC4EBO9vc3ewUuiTm8LXZX9A1vSbqxes="
   },
   "kmenuedit": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kmenuedit-6.3.1.tar.xz",
-    "hash": "sha256-tOmL2pdwj267LqBqDLrmAC/JGLlLVYDNrb8DTmuvGfE="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kmenuedit-6.3.2.tar.xz",
+    "hash": "sha256-Qj/29MiHhBskhtIBwEdVke5G+B+ud7xCrK1/BiOgpIY="
   },
   "kpipewire": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kpipewire-6.3.1.tar.xz",
-    "hash": "sha256-L0I5TMQBg8GTxFFaFXLMg6ThUMdQwOOQJNSoV/eD2No="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kpipewire-6.3.2.tar.xz",
+    "hash": "sha256-tfrOBwUuDsHbIeMbrjJD1jdjFveL4Gx32dW+W2sAHcQ="
   },
   "krdp": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/krdp-6.3.1.tar.xz",
-    "hash": "sha256-DCDM8OpX/Z4n1CiMvAX0BvT2TQ3mSQ1NrVerF3qpjbE="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/krdp-6.3.2.tar.xz",
+    "hash": "sha256-8YOE/nUH9I6W2sbnmiW2evRTLcRpw9evOv5uGacEK7M="
   },
   "kscreen": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kscreen-6.3.1.tar.xz",
-    "hash": "sha256-sHz48SuraNNvu1YS9ePP/cnpqWZFSxxHt7N/t7zwQLI="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kscreen-6.3.2.tar.xz",
+    "hash": "sha256-t1o93CWyh99vYfWv36DFYUYPhounl+LeQjMvSbxjgx4="
   },
   "kscreenlocker": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kscreenlocker-6.3.1.tar.xz",
-    "hash": "sha256-xp/mipWGPq7kFA+Mx+Qsgyy8j2ENfGhyuGXIkFKQFOg="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kscreenlocker-6.3.2.tar.xz",
+    "hash": "sha256-HGFMKH7rDX650p266FZ2HYLFfDgP1xbQQtumN5Sqgt4="
   },
   "ksshaskpass": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/ksshaskpass-6.3.1.tar.xz",
-    "hash": "sha256-7MFsTcIxmK4CmPbT9B/NG90kwezOHoIqsKu6sPz8qx8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/ksshaskpass-6.3.2.tar.xz",
+    "hash": "sha256-Pt5PYiwkJ3mi6AoJU/I5ZmWEe4f2kf4eYFSNMRoIRlk="
   },
   "ksystemstats": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/ksystemstats-6.3.1.tar.xz",
-    "hash": "sha256-sISrYbK3O1HSJQvc/r5svL8/0PaltxQa0hGhQaZqTts="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/ksystemstats-6.3.2.tar.xz",
+    "hash": "sha256-yqQodwGfM89ZfqE1Dnw9GxY6ENt/EAISk6fHmzXdYAM="
   },
   "kwallet-pam": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kwallet-pam-6.3.1.tar.xz",
-    "hash": "sha256-fo1V6tlAM9YRgZ1oyLnQFTX2i0a1hVytsYAU5PerRfw="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwallet-pam-6.3.2.tar.xz",
+    "hash": "sha256-l01jJ7QR0XcP82KCkUeY14/MmgYwIdsbZ3TvoYZ/y3o="
   },
   "kwayland": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kwayland-6.3.1.tar.xz",
-    "hash": "sha256-Ouk8BGplQl1xAgUWyjKtpdl7k+ekICODjHr9sx3SGmI="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwayland-6.3.2.tar.xz",
+    "hash": "sha256-bmyHe35vABp3F8OwK1OQW8kgpbdtyyT6gbGjO8NbhuM="
   },
   "kwayland-integration": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kwayland-integration-6.3.1.tar.xz",
-    "hash": "sha256-oL+Xas3ZXJ6tYYBcVa/4lNYDB+0jdT4RJD4PzqyATeM="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwayland-integration-6.3.2.tar.xz",
+    "hash": "sha256-rsrHJm3HkTqxBMaweOWluLpZkRgfDjsRSwnj1/+tOhQ="
   },
   "kwin": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kwin-6.3.1.tar.xz",
-    "hash": "sha256-mlC6DqpiCXg73vu2aOV9DL36cc6Ov70X/kRtttdz8kI="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwin-6.3.2.tar.xz",
+    "hash": "sha256-NlWYDV7NgODFnXMwwBBjLB29SFfpw8Mm8uMVIK/qnKM="
   },
   "kwrited": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/kwrited-6.3.1.tar.xz",
-    "hash": "sha256-DxQuRQ4Qh0E3Ur4Z1OPdhnCAxegVbaKBIqdkD+zD2SU="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwrited-6.3.2.tar.xz",
+    "hash": "sha256-BBxFpc9pvTQ3vnlemCvfn1W0924dJ4WKEWqzGZQP67E="
   },
   "layer-shell-qt": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/layer-shell-qt-6.3.1.tar.xz",
-    "hash": "sha256-jhnqJly7pLAQ4tSZcUDgyaC7taEbUKzMi9Qzjnr36X8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/layer-shell-qt-6.3.2.tar.xz",
+    "hash": "sha256-oOxyuozWpr03y8GFE14D1kg1zBEjZMCgWk7aNg7CFQA="
   },
   "libkscreen": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/libkscreen-6.3.1.tar.xz",
-    "hash": "sha256-hjJ+7bQsSmMuN2EWwo4QioH8oOxmWGiLoiqq5hZMiKI="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/libkscreen-6.3.2.tar.xz",
+    "hash": "sha256-+JPRcfvWxP2kOUGiQohe1umr5371Kv7Mr28Pxw6llOI="
   },
   "libksysguard": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/libksysguard-6.3.1.tar.xz",
-    "hash": "sha256-wiPlKQVitSqRDHAmCzyiczRyjmpjWRHrZyaocucXi6Y="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/libksysguard-6.3.2.tar.xz",
+    "hash": "sha256-EzI/aHhD8+TzfyYKn5DuOkd93pyx8D5qXl9FXqiK1ZU="
   },
   "libplasma": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/libplasma-6.3.1.tar.xz",
-    "hash": "sha256-ZFW0r/XYPxWGtLupf/qumziBtrAhguwVNfhy9/CPRgw="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/libplasma-6.3.2.tar.xz",
+    "hash": "sha256-/5UAl2fsnXPsSC/B5aDJAkuCJ6JHj543Glcs1rDlpK4="
   },
   "milou": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/milou-6.3.1.tar.xz",
-    "hash": "sha256-pNC/qsu9K9UT4vew2Mu9eqFQnX/yKLjA4dGy5cHgKI0="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/milou-6.3.2.tar.xz",
+    "hash": "sha256-zDSNHUUZmsMU45B1B73r/ipf8C8J9TFkcg/RwlokGZg="
   },
   "ocean-sound-theme": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/ocean-sound-theme-6.3.1.tar.xz",
-    "hash": "sha256-FwsjcbxKmhJj93hxSizL9Hr3xjtN6XWymwewNt387cE="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/ocean-sound-theme-6.3.2.tar.xz",
+    "hash": "sha256-RzE0iknWCHii6PJU+gGkswR1A2uWwjA14yXyPAyw+Gw="
   },
   "oxygen": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/oxygen-6.3.1.tar.xz",
-    "hash": "sha256-lpa4pMtcz5N3yxpq0/4dgZG3ZPXPX9Ryb85dPQAAfr4="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/oxygen-6.3.2.tar.xz",
+    "hash": "sha256-SSHY9uaZLzQW7jF2WRariC7hwtICIPvFLpxaDsTCGco="
   },
   "oxygen-sounds": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/oxygen-sounds-6.3.1.tar.xz",
-    "hash": "sha256-/vEbkcstwzACPIzqVNUg/AF7srpGzfNvUZKIfoku8L8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/oxygen-sounds-6.3.2.tar.xz",
+    "hash": "sha256-FRe0lUmKQG8oqssNu0zj91qSNgDuGSQnJmy6C1MvYKA="
   },
   "plasma-activities": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-activities-6.3.1.tar.xz",
-    "hash": "sha256-bh5PI/nos/je6pME3xF56jCwq2oRy59NfKIbFeV5Gm4="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-activities-6.3.2.tar.xz",
+    "hash": "sha256-miAwDzCtnXhcHiCxKyD+AlnoOUe1UNEOpjqx+R8d1nU="
   },
   "plasma-activities-stats": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-activities-stats-6.3.1.tar.xz",
-    "hash": "sha256-yAGQHGIUTzDs1+T3sXvI4FpFqxyz2AjI0KHVafAStaY="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-activities-stats-6.3.2.tar.xz",
+    "hash": "sha256-AZ9DGxUOz97P6yw5ToRVGlP5AdVr5MxLn8VpjAkUcJU="
   },
   "plasma-browser-integration": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-browser-integration-6.3.1.tar.xz",
-    "hash": "sha256-kaSXmq4aChMZSLCz+JcIvREGsH59sPwdU708omjaYSc="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-browser-integration-6.3.2.tar.xz",
+    "hash": "sha256-FRR06czpNigthBJIP5nlJsXxmaMEiFFcYaImEnd1eO8="
   },
   "plasma-desktop": {
-    "version": "6.3.1.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-desktop-6.3.1.1.tar.xz",
-    "hash": "sha256-zgKHR9MeF2vem/RoA7LaVKy8Beu8/52cWFzALpsmrP0="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-desktop-6.3.2.tar.xz",
+    "hash": "sha256-Xd6tBlYj5lFwW4iYrGEkwszcDP60eiwTaKl9L9K/akg="
   },
   "plasma-dialer": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-dialer-6.3.1.tar.xz",
-    "hash": "sha256-tAHrvzbg2H7Ahaks9jhi3Qtc+Q1arJf+MOuaoRglaY0="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-dialer-6.3.2.tar.xz",
+    "hash": "sha256-u9VpmwV9iW7f6voQQsJVfXsH30RmWb4yI725PwSqcnc="
   },
   "plasma-disks": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-disks-6.3.1.tar.xz",
-    "hash": "sha256-6ugUwDPoNzPwklsMvYpADX8wolJOl7IDJmlZazXmbL4="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-disks-6.3.2.tar.xz",
+    "hash": "sha256-NtpuEA+YgYbVdAEOWCvqCYZKzkvmJB0n8dUlsrNJ4oc="
   },
   "plasma-firewall": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-firewall-6.3.1.tar.xz",
-    "hash": "sha256-rSJxJsaGCJ+TadzMlCfAoLzED6bIbI38rmedhMY/Iz0="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-firewall-6.3.2.tar.xz",
+    "hash": "sha256-7Npq6lqIeT4LX/eKzRbaL7nMT7GtukMmmZaLAuFcpNQ="
   },
   "plasma-integration": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-integration-6.3.1.tar.xz",
-    "hash": "sha256-RGVnVx3ItDRHt7ev17gtm6KmBCE5PIXLsQm7ZfVAqcI="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-integration-6.3.2.tar.xz",
+    "hash": "sha256-iGhNbUp/6mUA9zsQCginZXFVH+SKyXPQQNXiwhHlKGA="
   },
   "plasma-mobile": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-mobile-6.3.1.tar.xz",
-    "hash": "sha256-6pV4E9pESUQEIBNxnyjGYDAjcQaJd5Ohkq07SaC5aN8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-mobile-6.3.2.tar.xz",
+    "hash": "sha256-xVf2Y4oxke9UG+7v5o4orYQfVe1WCvzYD4vn0y+w/Pw="
   },
   "plasma-nano": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-nano-6.3.1.tar.xz",
-    "hash": "sha256-cnbTzAC4dhIm5Srj9L5MZnHnkckLtTNkMd46d0WZg18="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-nano-6.3.2.tar.xz",
+    "hash": "sha256-hCtHj2Zt2CUXiCQIaI2j2Y4lA5x0yK9aqtEZqCCAkX4="
   },
   "plasma-nm": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-nm-6.3.1.tar.xz",
-    "hash": "sha256-r8cJO2AMMVzRr3UvitP3mVcxov/FL7ibB04vqIsAAGQ="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-nm-6.3.2.tar.xz",
+    "hash": "sha256-uukK2N7M9ASJIhuuZI49g+ZwMOA4fbzlXtn7OvTsvrY="
   },
   "plasma-pa": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-pa-6.3.1.tar.xz",
-    "hash": "sha256-tsXEATNDjxrqSrwoCNwgEl8d8XqUAVbOd65vGV1JtUg="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-pa-6.3.2.tar.xz",
+    "hash": "sha256-W65TRQ0bXRiHgXSeq1WCc1FMfrjl04fgiEieXbikBbY="
   },
   "plasma-sdk": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-sdk-6.3.1.tar.xz",
-    "hash": "sha256-lVEIrjJz6aS87xadFbQCXPP6Dw1Pbgc2flbTlke09wk="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-sdk-6.3.2.tar.xz",
+    "hash": "sha256-oajdRw3V8/RzS5rPGlbRZ445/ntRXtoBScuRMHugoUU="
   },
   "plasma-systemmonitor": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-systemmonitor-6.3.1.tar.xz",
-    "hash": "sha256-rgufAUhIlwE8Ds5NXy+wAj2ox/JDnCjtfPA5BJrXG7o="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-systemmonitor-6.3.2.tar.xz",
+    "hash": "sha256-B4oTjqb+oLPk1JbepLD1PDCVTYWR+UmP1/gwWOI8HSI="
   },
   "plasma-thunderbolt": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-thunderbolt-6.3.1.tar.xz",
-    "hash": "sha256-2SE1dprNJtc2ZGcbJ1rdZXk0aCwJQmNkccU15K+8HxM="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-thunderbolt-6.3.2.tar.xz",
+    "hash": "sha256-Y5EaRXfSwzVhSQ02jN5kT53vn/mpzLNlgykPHP8ViXc="
   },
   "plasma-vault": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-vault-6.3.1.tar.xz",
-    "hash": "sha256-NmlP79pR3/5L2qU1Ba6JmFGOTHeu1Uc6F+wz7qKvYcQ="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-vault-6.3.2.tar.xz",
+    "hash": "sha256-/Z29Pet2m/z7MP3q6ADHBs9IX7VERzdDvJiw6Id3DFM="
   },
   "plasma-welcome": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-welcome-6.3.1.tar.xz",
-    "hash": "sha256-QNtYD3aSZXENGY12+Q34faxezQ8c+4RwyZyMPx/WKxs="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-welcome-6.3.2.tar.xz",
+    "hash": "sha256-KA+X9HuXCjdi8Whjd+MnMnmg0UIykLvjkT0GzQEMilo="
   },
   "plasma-workspace": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-workspace-6.3.1.tar.xz",
-    "hash": "sha256-YX0qMjAwStou3Kx9h1nTZt2vmbWb2IU7zkcc9EuTQcU="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-workspace-6.3.2.tar.xz",
+    "hash": "sha256-8/AKsDgv7mu9JLuARpHl8NU0EPocbvspSFC5CbnB5Jk="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma-workspace-wallpapers-6.3.1.tar.xz",
-    "hash": "sha256-9ElLw7vxa2dlfx/Pa/YmAr6m6ZSaTgQHRNVX5+F3xg8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma-workspace-wallpapers-6.3.2.tar.xz",
+    "hash": "sha256-PCT5n3V6xwAHU9vNwxCP2s5Cm9Dg0fFphwhJv3XBhYU="
   },
   "plasma5support": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plasma5support-6.3.1.tar.xz",
-    "hash": "sha256-ZmOW904n3B+0Gqgvyv1aszyHjx6waueTxFviK3CmuWE="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plasma5support-6.3.2.tar.xz",
+    "hash": "sha256-LI+uLoc3NlbUU1RB7wke3/gNXdW5qQXlPad4cVMTJto="
   },
   "plymouth-kcm": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/plymouth-kcm-6.3.1.tar.xz",
-    "hash": "sha256-FOGUUdBQ4LwAh7WB3T9n7rghmahyKjPfpjP4/BFW2RE="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/plymouth-kcm-6.3.2.tar.xz",
+    "hash": "sha256-o8wuXxLrEzwcIFFNhfq5OmHf3VykxpCIqqY6bBcISQo="
   },
   "polkit-kde-agent-1": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/polkit-kde-agent-1-6.3.1.tar.xz",
-    "hash": "sha256-+KzSVw3ok3YF1XFxAXiWV1uG8tXVbmCI7ec/EG2fC7I="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/polkit-kde-agent-1-6.3.2.tar.xz",
+    "hash": "sha256-ufoEftFgZvh6y44HzSimagS5qbvmlrGZWxkRLLOfnow="
   },
   "powerdevil": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/powerdevil-6.3.1.tar.xz",
-    "hash": "sha256-vG3tC8vCF+g9Eb6CcmqKc35+XzBB19F9PkCz7/ueY5E="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/powerdevil-6.3.2.tar.xz",
+    "hash": "sha256-24WOhTm34ryfluijUYaDN3KEuVJ1sOaGF3+ysMJEUns="
   },
   "print-manager": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/print-manager-6.3.1.tar.xz",
-    "hash": "sha256-Wr1OGleC5MMQnFqTLM0YOI7GuSqGYVcRfhwY0vzjCYA="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/print-manager-6.3.2.tar.xz",
+    "hash": "sha256-LMG9d/iB5fyzD/yxt7er7gLkqU5upSaQmMbGDbPgAoA="
   },
   "qqc2-breeze-style": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/qqc2-breeze-style-6.3.1.tar.xz",
-    "hash": "sha256-KekUqfsUBVIEa/gUEpqGFcGM+08V2n+74bGeb4i9wlo="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/qqc2-breeze-style-6.3.2.tar.xz",
+    "hash": "sha256-CXSqsi0owRUNsiQef+HTMF5TSpea5tqq+iSoDmpa4iQ="
   },
   "sddm-kcm": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/sddm-kcm-6.3.1.tar.xz",
-    "hash": "sha256-jpz5ajBr/a5PHPV16X45Mw6k88526wkhZq3R/spcRgw="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/sddm-kcm-6.3.2.tar.xz",
+    "hash": "sha256-7ONNb/RIWlH5/6lencPIeBHmCwblJ7GE+57FkI6eRFA="
   },
   "spacebar": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/spacebar-6.3.1.tar.xz",
-    "hash": "sha256-vy5JcIKk5bYpa4NZKYkNI9qbobPbSU+GEjfWlvbEmb8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/spacebar-6.3.2.tar.xz",
+    "hash": "sha256-3x0z66tQHvS/ZY1MiUqHDD/mSL2DbF/F7iBYfN4JPO4="
   },
   "spectacle": {
-    "version": "6.3.1.2",
-    "url": "mirror://kde/stable/plasma/6.3.1/spectacle-6.3.1.2.tar.xz",
-    "hash": "sha256-g35ejQ745SL01qN9pInk+G2DZJkfz3lsWP0FJvgc+go="
+    "version": "6.3.2.1",
+    "url": "mirror://kde/stable/plasma/6.3.2/spectacle-6.3.2.1.tar.xz",
+    "hash": "sha256-SBwlsYNLYKagv/43Bqo+JQCafTWZXLN3hH86luh1d0s="
   },
   "systemsettings": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/systemsettings-6.3.1.tar.xz",
-    "hash": "sha256-DQMlonuIM5JbSGx8DtfKVvcflNH8ou6K/YyH7BJva28="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/systemsettings-6.3.2.tar.xz",
+    "hash": "sha256-JPiN7hbV0LO1Gsiyy8LkYSV/46nK4rcIMeQi90BHa60="
   },
   "wacomtablet": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/wacomtablet-6.3.1.tar.xz",
-    "hash": "sha256-1jYb+u2eItJy9Di+5TY5GUvF+Z5Mb5E4Et9mTXGTdX8="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/wacomtablet-6.3.2.tar.xz",
+    "hash": "sha256-KbruzkQA87ETap1ecSYXXPVgCluHw3xZoWtsRhG9NHY="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.3.1",
-    "url": "mirror://kde/stable/plasma/6.3.1/xdg-desktop-portal-kde-6.3.1.tar.xz",
-    "hash": "sha256-/ynkBVLbb6tvJxf5dCtgWYPGqeDtvzYEId4ZADpelWc="
+    "version": "6.3.2",
+    "url": "mirror://kde/stable/plasma/6.3.2/xdg-desktop-portal-kde-6.3.2.tar.xz",
+    "hash": "sha256-zfedjgLZvplekbjU0xfgNEECdTXo/J7nRuuFD8B2A0E="
   }
 }
\ No newline at end of file
