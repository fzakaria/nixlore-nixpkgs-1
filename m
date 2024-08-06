From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.1.3 -> 6.1.4
Date: Tue, 06 Aug 2024 14:19:36 +0000
Message-ID: <332737.patch.5bf97d939ffe@nixpkgs.nixlore.dev>
In-Reply-To: <332737@nixpkgs.nixlore.dev>
References: <332737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332737/commits/5bf97d939ffe1ca87229a85a8fcafeda547b9bc3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 384 ++++++++++++-------------
 1 file changed, 192 insertions(+), 192 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 6989de35d6e0..1dbb8340e05c 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,322 +1,322 @@
 {
   "bluedevil": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/bluedevil-6.1.3.tar.xz",
-    "hash": "sha256-uaKIDTYaGWe9jenlCIfM1jtenKm7k14ZSPa2GaJoKzk="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/bluedevil-6.1.4.tar.xz",
+    "hash": "sha256-cPjpXMm1kSBOgjJ4kkBHqeOWWwOFv5oSIgEy5sAMFA8="
   },
   "breeze": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/breeze-6.1.3.tar.xz",
-    "hash": "sha256-8Vu6jd7QdZVTRlbeerDbrJsM3uhGLVOqqjCbPPLVdtE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/breeze-6.1.4.tar.xz",
+    "hash": "sha256-Imcm3zewPLyuFUCfy13Dtp9WCu5oVB5AHivXYIDaAaU="
   },
   "breeze-grub": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/breeze-grub-6.1.3.tar.xz",
-    "hash": "sha256-7INKgZa/CokwRl5cOJcUfickR7NHy91eHiWYSBSvPKE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/breeze-grub-6.1.4.tar.xz",
+    "hash": "sha256-kU++NVAJnd4PBufxsixTui7iF+7Dz+d3GntvbWxicAQ="
   },
   "breeze-gtk": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/breeze-gtk-6.1.3.tar.xz",
-    "hash": "sha256-pSf00cR8y2hE3ukYHrHnaeBNrLvAHB0dP11UZFKaxds="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/breeze-gtk-6.1.4.tar.xz",
+    "hash": "sha256-Xlv86u28XdtpPxd17QAuWBmyYXgyGjHclNO/2NYQrsk="
   },
   "breeze-plymouth": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/breeze-plymouth-6.1.3.tar.xz",
-    "hash": "sha256-6hrTm0KNg11J9P1t5e+dDh3V3fpXDZ3+BgFC/ILVQus="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/breeze-plymouth-6.1.4.tar.xz",
+    "hash": "sha256-6XdesIkZALeHBnBNjIpCY5cMrHUzmL8REcXkhzevL/4="
   },
   "discover": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/discover-6.1.3.tar.xz",
-    "hash": "sha256-RaKX38uQcKq8jdoLvnjamjALJwc7MXVuik6BpfmIUYM="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/discover-6.1.4.tar.xz",
+    "hash": "sha256-ZOc+mQvr4TomFCRfA761HFAnwoX8eTMJos/3nmFW0oQ="
   },
   "drkonqi": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/drkonqi-6.1.3.tar.xz",
-    "hash": "sha256-e6GpnkRP4N3nPjxgTZTmxwxJzy0/k6Ct4+y70oWoIK0="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/drkonqi-6.1.4.tar.xz",
+    "hash": "sha256-a5cXw7BrkHFLQLw/iyiNJM2uI5Bgk2JXfuDh6QHgOFs="
   },
   "flatpak-kcm": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/flatpak-kcm-6.1.3.tar.xz",
-    "hash": "sha256-x+bInKwBbLMjJaYgxt/pxaKjfm5AUBBgvA8Gejy6VIE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/flatpak-kcm-6.1.4.tar.xz",
+    "hash": "sha256-5Bt38ewwuLIkDLCQA0EOYB2s3VkhIuCFNeXFsVeCvhI="
   },
   "kactivitymanagerd": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kactivitymanagerd-6.1.3.tar.xz",
-    "hash": "sha256-QMSY5lr+cDnEZM+6pEKp46VhQMvUW2O2lXJnJgxTdGA="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kactivitymanagerd-6.1.4.tar.xz",
+    "hash": "sha256-mJZSw3G6gRw+ubFhswaH9Gyv/DvB+skXVUx5UUqYcMA="
   },
   "kde-cli-tools": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kde-cli-tools-6.1.3.tar.xz",
-    "hash": "sha256-2WkFHigyym6wDrwiI0g05GovPL/Gw9TuipYgWLFLyHo="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kde-cli-tools-6.1.4.tar.xz",
+    "hash": "sha256-1thK/HG6tr7EXKhzM7JhaUkgzCJGNFs2PMRp7a2uGuI="
   },
   "kdecoration": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kdecoration-6.1.3.tar.xz",
-    "hash": "sha256-Fd1Hn0LrSrZ1JpTTEpqkIWSuyZVNtb4Et8O7fIEbDfs="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kdecoration-6.1.4.tar.xz",
+    "hash": "sha256-h/DgCGkHjhBIVRkqtC22PR1qTSul6QvzU2kIteS3u/E="
   },
   "kde-gtk-config": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kde-gtk-config-6.1.3.tar.xz",
-    "hash": "sha256-D6T5VVepPYrW1FSmd/4/12kPeuBaZ4hSTEJXZhhATkY="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kde-gtk-config-6.1.4.tar.xz",
+    "hash": "sha256-s9TlyNoudSW9I8d6hUaOOnzzsanZyeiuaofiB6P5gBk="
   },
   "kdeplasma-addons": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kdeplasma-addons-6.1.3.tar.xz",
-    "hash": "sha256-nfd6Jaa8hqAtKp8/YaqGKa3sTBfVTcULdkv8VG+DBd4="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kdeplasma-addons-6.1.4.tar.xz",
+    "hash": "sha256-izOaflDG+fOj0UyvEF2D5/OhW7yWdDF+OdVV+6G+mhI="
   },
   "kgamma": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kgamma-6.1.3.tar.xz",
-    "hash": "sha256-re1ChFLwgRQWE/RnSLVskHhQqjBVc7BpKfupTqDeU1s="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kgamma-6.1.4.tar.xz",
+    "hash": "sha256-vSCIKmZ2p2oGIGtCQ2irSu9yeYcepUYbvYUi2sFxinw="
   },
   "kglobalacceld": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kglobalacceld-6.1.3.tar.xz",
-    "hash": "sha256-NZFV80VJSPJxeuZ4XtHm3C3IwoHmUmywaFLPSqGioGI="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kglobalacceld-6.1.4.tar.xz",
+    "hash": "sha256-bLSTvqMxaskW6H9WAimal/HwL9wBZppS6iUiOmCFrag="
   },
   "kinfocenter": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kinfocenter-6.1.3.tar.xz",
-    "hash": "sha256-acS+v5fFqYDD2lfe7f/2KCVPA7fAlMyo10L1N7/EVzg="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kinfocenter-6.1.4.tar.xz",
+    "hash": "sha256-F539wiT/ZvHWkkVlYLHJ8N10tWjiMzRxgjFnCawlINk="
   },
   "kmenuedit": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kmenuedit-6.1.3.tar.xz",
-    "hash": "sha256-kAb7DlXK0PrUj522YsgUX4nkVQ8QiqdO+ydGcyj8TYU="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kmenuedit-6.1.4.tar.xz",
+    "hash": "sha256-xqLXReZAKEPbCrxjPv9jYtbk0tgO9OpbB9PZxdwK39A="
   },
   "kpipewire": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kpipewire-6.1.3.tar.xz",
-    "hash": "sha256-6yIXAk4786R3dUi5oL2ojKC5eRLSAzawP1lCsosbrvk="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kpipewire-6.1.4.tar.xz",
+    "hash": "sha256-qxFtVv2Kazbaa1lfWXz0OD2O0XH45iXcpnt6RkUzcTQ="
   },
   "krdp": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/krdp-6.1.3.tar.xz",
-    "hash": "sha256-l5e5+pznb0jHLZMnK91Hx3jnYNSm2UwfY5IidbNG0+o="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/krdp-6.1.4.tar.xz",
+    "hash": "sha256-dN6OGFvmfTW91mpBlMedf+TZh5SjPsm+kVQzyGvFkcs="
   },
   "kscreen": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kscreen-6.1.3.tar.xz",
-    "hash": "sha256-MAkZMFp58dQlFB6NNo3jsONei0/0xfpA5N8HAXrmBWs="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kscreen-6.1.4.tar.xz",
+    "hash": "sha256-mf5k7bCX/IKF7CvTIi0C/LXJVg0p/L5B9/S4mLHjMa8="
   },
   "kscreenlocker": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kscreenlocker-6.1.3.tar.xz",
-    "hash": "sha256-wpwPCYZBEakzy6dU4NsvlU/lFdE8OQSWdwrcnuwM5lM="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kscreenlocker-6.1.4.tar.xz",
+    "hash": "sha256-HccK6N42XT7EH49aM7Rgma3VplDCNGn3pz9yyFs663M="
   },
   "ksshaskpass": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/ksshaskpass-6.1.3.tar.xz",
-    "hash": "sha256-8alT3TLBqWiPR6x+QVhkRumsx86U1HjkT/RTA+EkXmk="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/ksshaskpass-6.1.4.tar.xz",
+    "hash": "sha256-W3Izf5OaqBRI6JK9PLYvWb120M0PnYBwAUYDP7vZZQw="
   },
   "ksystemstats": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/ksystemstats-6.1.3.tar.xz",
-    "hash": "sha256-yf21zEfMTz9m2SpsSSyoElsD8DR1UW3s+0yIe7sDToU="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/ksystemstats-6.1.4.tar.xz",
+    "hash": "sha256-pBETmZ+QdzzYfy5u10solTu6fA9vnQ1xMWSF7jvAg5w="
   },
   "kwallet-pam": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kwallet-pam-6.1.3.tar.xz",
-    "hash": "sha256-a4Bx2DjIEPqYIffapn2Sn7bWPHZvdGzFrIVfd4wHQNo="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kwallet-pam-6.1.4.tar.xz",
+    "hash": "sha256-cySxPgMnz7c/20reiUjK0XuFTgIkHfqcF8urhY8vLjY="
   },
   "kwayland": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kwayland-6.1.3.tar.xz",
-    "hash": "sha256-aWdKZlbQQtlqOhOrHXB2qwVRxAvDh60z1pOk0Hfqmrw="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kwayland-6.1.4.tar.xz",
+    "hash": "sha256-hpHAbmWsLHOd5IQsDRIZV577SuGGS4YU3HSkZF3Vl3Q="
   },
   "kwayland-integration": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kwayland-integration-6.1.3.tar.xz",
-    "hash": "sha256-tEGDxOWWD2ZO8fDjnQxOSLMjM6NOPp0mCZ50JFCJE80="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kwayland-integration-6.1.4.tar.xz",
+    "hash": "sha256-XB4oE4Yh2AYd75CGQsahPqttMRkoUFL2oeF3lLOAzk4="
   },
   "kwin": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kwin-6.1.3.tar.xz",
-    "hash": "sha256-+yO50IU4G6lFXNPzrKGEsTenZTlRyp97ePnnRt0Mxr8="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kwin-6.1.4.tar.xz",
+    "hash": "sha256-/P/ORo3qI6ksrTOsGxJkxVwHmdSX9U9rjiNDnc2t6zo="
   },
   "kwrited": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/kwrited-6.1.3.tar.xz",
-    "hash": "sha256-NEjWfgqZKBPlL5MMuNHDzCDqKwwYG2fVV9an2tlYoCM="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/kwrited-6.1.4.tar.xz",
+    "hash": "sha256-z76mnrm3S33+/m1m8Jso3os0jMt8rF7sZUtKRlJFgUs="
   },
   "layer-shell-qt": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/layer-shell-qt-6.1.3.tar.xz",
-    "hash": "sha256-ogG9PIZxMOlsrnXc/sB/gq903C6AdNjRvZsK4mRb+AI="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/layer-shell-qt-6.1.4.tar.xz",
+    "hash": "sha256-YjnS3GvvU4a5SOwhgCAqGPdeI/N5AsLXQQ+zgR37Mmg="
   },
   "libkscreen": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/libkscreen-6.1.3.tar.xz",
-    "hash": "sha256-mYjzc27D2Rf3uL8XWcEcFVqOxX/P14dkIOS7lxizspM="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/libkscreen-6.1.4.tar.xz",
+    "hash": "sha256-cwJivuy8YnC5avwNP7v+tUa044OIkiKzhdB67LQsZns="
   },
   "libksysguard": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/libksysguard-6.1.3.tar.xz",
-    "hash": "sha256-auhjE6pj0z1fvn+LkUgCzmxu913ujACf4a5NX1tb/6Q="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/libksysguard-6.1.4.tar.xz",
+    "hash": "sha256-0qeuvJVxzoG0ynkJW3Sg2RgpwkkwPSJGIDggOkxWxbE="
   },
   "libplasma": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/libplasma-6.1.3.tar.xz",
-    "hash": "sha256-WitrfFObbRcanCt0PVVKdNzz5XUSoEI7RvzpL6KlRd4="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/libplasma-6.1.4.tar.xz",
+    "hash": "sha256-Kv4xTZlg6G4NF5mqwmkExWZb4pNNXZ1chTO6liprhBA="
   },
   "milou": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/milou-6.1.3.tar.xz",
-    "hash": "sha256-3mmK3FbSl/M2t1bcweMR1VuEw0M8ItGzbe1+xZ4J64g="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/milou-6.1.4.tar.xz",
+    "hash": "sha256-coA8zCCnhG7kWY/h6yyFobz+aKxeI3ZuS0tgelJyAII="
   },
   "ocean-sound-theme": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/ocean-sound-theme-6.1.3.tar.xz",
-    "hash": "sha256-BvlrEUhxYCsrXS182QYb5QHhJ4n/v4BCQUmoN3Qlmhg="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/ocean-sound-theme-6.1.4.tar.xz",
+    "hash": "sha256-ogAEz6y4sNzp5d63LXVe6Wv9GOtzB6ChuCnDL9ylb1w="
   },
   "oxygen": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/oxygen-6.1.3.tar.xz",
-    "hash": "sha256-sueB9dxPER4XSFo0KZcA9I/mv2aElLOgCFe4QrjK7aE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/oxygen-6.1.4.tar.xz",
+    "hash": "sha256-A2AX2f33J2TLS7B4lypdlcYdYvhlEAxW71qBHjGrqdU="
   },
   "oxygen-sounds": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/oxygen-sounds-6.1.3.tar.xz",
-    "hash": "sha256-fydxab5p7JnWuSNTajM1IkpxwbJ9RBBieqyxFzujutQ="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/oxygen-sounds-6.1.4.tar.xz",
+    "hash": "sha256-aHXpmEzhnHnsGZ9uju0f2FoIinhmlxCoj2ErWCqjQck="
   },
   "plasma5support": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma5support-6.1.3.tar.xz",
-    "hash": "sha256-N9h193+PDUY7QJzDHilsWB2+c+dawBTbOuETcqUf920="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma5support-6.1.4.tar.xz",
+    "hash": "sha256-yZ/VDWSW988SPRHjdnkLy81sgGcK9+kD7gKVrULdRNY="
   },
   "plasma-activities": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-activities-6.1.3.tar.xz",
-    "hash": "sha256-ZVMwdtu/P4BaUniR1wQTT5E0riKwIDxhkppgiO/d65A="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-activities-6.1.4.tar.xz",
+    "hash": "sha256-7LOVeSNL/+uPUYq30ZZAkbMW8Pl8JRyJCZLud7j1IoY="
   },
   "plasma-activities-stats": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-activities-stats-6.1.3.tar.xz",
-    "hash": "sha256-++IjXZEfb3EvXMMS2AeZnMKNhKJG1Gd4GtUolWuJ1mk="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-activities-stats-6.1.4.tar.xz",
+    "hash": "sha256-kvrmvylZTF/pliUIa8lPW7q5knYPlta0Mk6Txex/IHc="
   },
   "plasma-browser-integration": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-browser-integration-6.1.3.tar.xz",
-    "hash": "sha256-nvNqT954ZT2UtgIcmyTP9N+i2CS0or99UsM6u+23acA="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-browser-integration-6.1.4.tar.xz",
+    "hash": "sha256-1r+a6v48iw5lzB78SEbQwhI20Elh3qjG1qezPi1MPFU="
   },
   "plasma-desktop": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-desktop-6.1.3.tar.xz",
-    "hash": "sha256-Ni9k+hrxwpXX/a3hRr9XURdiVsGf1B3RhQ//NgPCH60="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-desktop-6.1.4.tar.xz",
+    "hash": "sha256-g7iX9gL73LjVcZCMJ/IwPh+LqN3tM8GwN1JDfEEkh9E="
   },
   "plasma-disks": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-disks-6.1.3.tar.xz",
-    "hash": "sha256-EW7esxGyiHxH/afrIEDgI4zsMJkK6Sj5bis1x4x/88Y="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-disks-6.1.4.tar.xz",
+    "hash": "sha256-eV9r2rov6XnVg2R5ER/D1vxrKgs1W0jIMz21q7XfTEc="
   },
   "plasma-firewall": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-firewall-6.1.3.tar.xz",
-    "hash": "sha256-8qCnTgGWljDNIaDwNpepJOoz1tovkrCNkA0ouXhDz5M="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-firewall-6.1.4.tar.xz",
+    "hash": "sha256-yz8cmu0MZZ4KvKPIIEGGDr9ACfDnMQPrVlKZtIo3u2Q="
   },
   "plasma-integration": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-integration-6.1.3.tar.xz",
-    "hash": "sha256-o+9zeVtffU1LPFYmRcD9wxwwNEmcxq1hzUjM+z/j5Vs="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-integration-6.1.4.tar.xz",
+    "hash": "sha256-CKEoI/14574E4j8d0fXubrFTXKtWEjfW79Sw0DLcqnQ="
   },
   "plasma-mobile": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-mobile-6.1.3.tar.xz",
-    "hash": "sha256-4A5dYJFDh6eMDq+JBuSfjFwOaF3u/ZR7YB4mKWuovAI="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-mobile-6.1.4.tar.xz",
+    "hash": "sha256-lJsF1BwFpadOS3qqoFBg/B5AabOPT87AbCnLy/kjMNI="
   },
   "plasma-nano": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-nano-6.1.3.tar.xz",
-    "hash": "sha256-I2xd3ctRoisUIkISV4Xt+4bFpLGsqby11XvqS1ISiJg="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-nano-6.1.4.tar.xz",
+    "hash": "sha256-hE59Cmt4GSgN85e6mcRNQsJ1A5N7/yoTpqxDrrjYiMI="
   },
   "plasma-nm": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-nm-6.1.3.tar.xz",
-    "hash": "sha256-W1ECrXyAjrL6SwNu9IXWWG0ldfB4kHbe3vwTAKuQEXw="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-nm-6.1.4.tar.xz",
+    "hash": "sha256-FK9HEIzzKvaMANDOb7NifztKkeLgV6bvW6j8/Lb1BeE="
   },
   "plasma-pa": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-pa-6.1.3.tar.xz",
-    "hash": "sha256-QhGwXwNtgORVpMKjIYQmYBf+Xc0B+3UydgrIHYhqrfc="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-pa-6.1.4.tar.xz",
+    "hash": "sha256-NEvUYKj2qf9E6/cT9kWfsdxcOrHD7aWs9m+8kfPkc00="
   },
   "plasma-sdk": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-sdk-6.1.3.tar.xz",
-    "hash": "sha256-WvX+d07UC0cOFUj+Q7ziudyEL08BAkXD9YMqh2iVND8="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-sdk-6.1.4.tar.xz",
+    "hash": "sha256-8GZKIu6Z9BUFC8LtWD2KE3IUrLKCkwyw8eDZsX7Sc0o="
   },
   "plasma-systemmonitor": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-systemmonitor-6.1.3.tar.xz",
-    "hash": "sha256-/4Li/XqETT0sZSU3p4PgCfPEKGl3ZxRSDUOYFfyy2Pk="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-systemmonitor-6.1.4.tar.xz",
+    "hash": "sha256-JipI0p2gYbx2qnwkkE1IKLwt7AtmQKz/zjeZGUxL5Fc="
   },
   "plasma-thunderbolt": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-thunderbolt-6.1.3.tar.xz",
-    "hash": "sha256-e8vd70aJge9Tb1C+aOUCPVCpNthIbbjGwJSjj4bywt4="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-thunderbolt-6.1.4.tar.xz",
+    "hash": "sha256-gahEJUn8r3wA/VESR0jB1IhcUTrCSwq4nwSGbabtTGw="
   },
   "plasma-vault": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-vault-6.1.3.tar.xz",
-    "hash": "sha256-0BTyDwLObGKJ9UEttoWZbDzPpwSh5seyLls0LqBEG3A="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-vault-6.1.4.tar.xz",
+    "hash": "sha256-NKT/TFub9v51xOqwIl2uohwlEpF53vyJsLkuyxp7yN8="
   },
   "plasma-welcome": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-welcome-6.1.3.tar.xz",
-    "hash": "sha256-QW01aN6uKfRBNddU37o5+RKyQ1tJTe0g6P+fO5A0tBw="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-welcome-6.1.4.tar.xz",
+    "hash": "sha256-pK22ef6cdc3cUVOmMTgJoRtMRxndEFkNBE0pNcfVO34="
   },
   "plasma-workspace": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-workspace-6.1.3.tar.xz",
-    "hash": "sha256-eZze+1KFbbcnO7SaIFxuBXFl53uuxITHxiLuaILE1co="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-workspace-6.1.4.tar.xz",
+    "hash": "sha256-yyCZ3TnAsj/0sFyM9leEUYcHXTH3X+QfD+Ae3OVsjVY="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plasma-workspace-wallpapers-6.1.3.tar.xz",
-    "hash": "sha256-IUtAcRwLZ3gZtrMKUe5hky7uWuK0Rv0zByMYZ5HYdjE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plasma-workspace-wallpapers-6.1.4.tar.xz",
+    "hash": "sha256-iPZcI2CNeTMXzDaeqO792rJuYaIcptQ0oCDv7ppbQ8Q="
   },
   "plymouth-kcm": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/plymouth-kcm-6.1.3.tar.xz",
-    "hash": "sha256-av1sfAERo9jiUB1ZE8ZKtT03e1F/lZDocQ1vIlTj+rc="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/plymouth-kcm-6.1.4.tar.xz",
+    "hash": "sha256-K1U6vuM4JPLWEtW2Qd3pkL746Qvw7L13zF6gSHwDNFw="
   },
   "polkit-kde-agent-1": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/polkit-kde-agent-1-6.1.3.tar.xz",
-    "hash": "sha256-J7naZQVrHQeso7YGQfyP+kHp3QP/0eE4GD9kFhPyOW8="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/polkit-kde-agent-1-6.1.4.tar.xz",
+    "hash": "sha256-ePqZS3Eqq82+/e8MBfr9oEasPOTlBlfYGjzDD6Jd278="
   },
   "powerdevil": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/powerdevil-6.1.3.tar.xz",
-    "hash": "sha256-Yk+MlJgFbTxwZbtypho4H6ICHcNvWh8yxzVDWyOZGPM="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/powerdevil-6.1.4.tar.xz",
+    "hash": "sha256-oalm4uJJgwXjM5fvJ9+mjRAlX8twmbDZHF7ajUKQE+U="
   },
   "print-manager": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/print-manager-6.1.3.tar.xz",
-    "hash": "sha256-lQVGnobiA2Pkvt3GlI2dngeoNzrtt6+Zkoy5gQHduwQ="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/print-manager-6.1.4.tar.xz",
+    "hash": "sha256-xXR79USAS6EhED0mRP/dblLtgEZWgpLMohdROnbQDt8="
   },
   "qqc2-breeze-style": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/qqc2-breeze-style-6.1.3.tar.xz",
-    "hash": "sha256-SUcxLh5ygpI9+r/mxttg6Qw89MMpCSy30Hf3GEVRvmg="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/qqc2-breeze-style-6.1.4.tar.xz",
+    "hash": "sha256-j7m8QVb53JIMY7DYr6pKrLcutlDpB8BtrN44v9VdUWg="
   },
   "sddm-kcm": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/sddm-kcm-6.1.3.tar.xz",
-    "hash": "sha256-DPFM4SVP+2l1AqktfiISXm1EuwjnXmH/31hCZevCrO0="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/sddm-kcm-6.1.4.tar.xz",
+    "hash": "sha256-IE9gmeyxQOtYjOkHT/zBRCES4pHSzd7obDGYPJ9OFKA="
   },
   "systemsettings": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/systemsettings-6.1.3.tar.xz",
-    "hash": "sha256-ZboE8iq02/64yaBrVAsuqdVv5+m6KVNEpcfmtj8YITE="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/systemsettings-6.1.4.tar.xz",
+    "hash": "sha256-wOomYnfMt1mns7nFidYJlnTz4/YD56pHHtidxq0AfaM="
   },
   "wacomtablet": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/wacomtablet-6.1.3.tar.xz",
-    "hash": "sha256-EyUCUdeg1MGq+d0XhDM31W2OMLdgDziSVXaRAkgBj58="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/wacomtablet-6.1.4.tar.xz",
+    "hash": "sha256-Uy8DnsW7JltwxlyeDiiwNh39Tzt71Z4nj0nZ26szf4k="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.1.3",
-    "url": "mirror://kde/stable/plasma/6.1.3/xdg-desktop-portal-kde-6.1.3.tar.xz",
-    "hash": "sha256-gkz+ewZXhb5/gCqBJpLVCbghPWSphNl+gwRI9wqhPMY="
+    "version": "6.1.4",
+    "url": "mirror://kde/stable/plasma/6.1.4/xdg-desktop-portal-kde-6.1.4.tar.xz",
+    "hash": "sha256-OMoV/YbV/vLMeayY9WtM09k879MugtOyJGu3dALcp7I="
   }
 }
\ No newline at end of file
