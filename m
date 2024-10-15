From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.2.0 -> 6.2.1
Date: Tue, 15 Oct 2024 15:31:05 +0000
Message-ID: <348812.patch.5ba235f31833@nixpkgs.nixlore.dev>
In-Reply-To: <348812@nixpkgs.nixlore.dev>
References: <348812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348812/commits/5ba235f31833a6632565e892791d7c06857e06ff
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json        | 396 +++++++++---------
 pkgs/kde/plasma/plasma-workspace/default.nix  |   2 +
 .../plasma-workspace/dependency-paths.patch   |  10 +-
 3 files changed, 205 insertions(+), 203 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 3b4324a6c756..03bc77789af6 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,332 +1,332 @@
 {
   "bluedevil": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/bluedevil-6.2.0.tar.xz",
-    "hash": "sha256-jj5xMBc00iyEof9cEMgfpSpQv0ftK/ST/gWoi/y9Hns="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/bluedevil-6.2.1.tar.xz",
+    "hash": "sha256-B0O5qCynj2hayN8tmTCa/c/s2PhnMqltLNZvQZHOSwM="
   },
   "breeze": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/breeze-6.2.0.tar.xz",
-    "hash": "sha256-+WWgn+GZhG1VNmxhFOqTNnPKTMfcuB4kDJwK5HkV7lE="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/breeze-6.2.1.tar.xz",
+    "hash": "sha256-91X/9z0cTcYbaHIYfO2Mxvho4O9lVlmalzFQhVL43J4="
   },
   "breeze-grub": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/breeze-grub-6.2.0.tar.xz",
-    "hash": "sha256-O4WW1N6rcnnP6gbif1STLq9ccHBnzCwjHsSmHns3Rbs="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/breeze-grub-6.2.1.tar.xz",
+    "hash": "sha256-wmHD53dQHd1lrLKiy90fksVBSKPFwyc0i+XxsPcJCXE="
   },
   "breeze-gtk": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/breeze-gtk-6.2.0.tar.xz",
-    "hash": "sha256-phHkRK7KNPFv5uCQEekBT88rtdlCLdZEAR9EDMxTdbg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/breeze-gtk-6.2.1.tar.xz",
+    "hash": "sha256-i1R41rcFaD8MLAdc6D4RN62X7WRNGjOdj5gsTcEj7w4="
   },
   "breeze-plymouth": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/breeze-plymouth-6.2.0.tar.xz",
-    "hash": "sha256-ggrcuEinbtdhtclGZWk3S20uAQL6ykX5EYxAbM/fV6Y="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/breeze-plymouth-6.2.1.tar.xz",
+    "hash": "sha256-esFwowhZ1E2zT4+GOW8APyEJMd8WUgppYkFPsAXqzhI="
   },
   "discover": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/discover-6.2.0.tar.xz",
-    "hash": "sha256-QP/KtDliA07UyISLqk41T0j/Pdi5TTKdw97sOGBklf8="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/discover-6.2.1.tar.xz",
+    "hash": "sha256-ce0t9IFEHvaeHVxvCZfwN22DqHFIUcbQFNEWS8jubZE="
   },
   "drkonqi": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/drkonqi-6.2.0.tar.xz",
-    "hash": "sha256-5t2XbT9O2A57wNoaM7j1eKE69VZPDjfcSe1Zo8TWjow="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/drkonqi-6.2.1.tar.xz",
+    "hash": "sha256-Xk260ZoKtwgFsR/tGO7bmhW7F1O8RESKkts8lpRWVVA="
   },
   "flatpak-kcm": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/flatpak-kcm-6.2.0.tar.xz",
-    "hash": "sha256-KiA+cpJXHvE3N4XCRJxQO+FUCNvfCnpZ1+mdjp3vGoE="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/flatpak-kcm-6.2.1.tar.xz",
+    "hash": "sha256-yKHwSAEXPqTEZktkk/8GizkL1AL3GrKBIra75xz5WYc="
   },
   "kactivitymanagerd": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kactivitymanagerd-6.2.0.tar.xz",
-    "hash": "sha256-65Q2EdhdGKxXk8O8gbl7dQevlwNN8Dhtm9DjmZnm4Gw="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kactivitymanagerd-6.2.1.tar.xz",
+    "hash": "sha256-vdggWWIqm6oB4Y4OS7JRoUyEG52mGjjlVoiGwwk8jM4="
   },
   "kde-cli-tools": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kde-cli-tools-6.2.0.tar.xz",
-    "hash": "sha256-e+BC+Yr0bMtflzWP+fpYyTA2BsmQnhyS7OViR9nT0rY="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kde-cli-tools-6.2.1.tar.xz",
+    "hash": "sha256-8Hc3ImgJg70jdR3nVOl9SmxLfP/I/OzFgPFHK4eRNik="
   },
   "kdecoration": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kdecoration-6.2.0.tar.xz",
-    "hash": "sha256-BdDTjuVcki2xNf2GTjXEdCmIp7JlFqNBuCTpgElgyRk="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kdecoration-6.2.1.tar.xz",
+    "hash": "sha256-k4ALPfgtDPf8IuTN99tnyJi7GUMXJR3FkzRL4ELpkIg="
   },
   "kde-gtk-config": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kde-gtk-config-6.2.0.tar.xz",
-    "hash": "sha256-m7Yirv6iCqkz+FJCwRxwdYFQqG95Yc83Un0UzW2Y+Wc="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kde-gtk-config-6.2.1.tar.xz",
+    "hash": "sha256-9WPUFglLK5N41LgDNt4N3tA4ddnqxx/4hDwQTLhn5ew="
   },
   "kdeplasma-addons": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kdeplasma-addons-6.2.0.tar.xz",
-    "hash": "sha256-KOZ46UTPzhgxqXT8SELp/JV3v9zTrxBtG4qFIrVvwg4="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kdeplasma-addons-6.2.1.tar.xz",
+    "hash": "sha256-3yAM0Gs+aMZjnX/JJ9OK4vp/n60MtHLfalpuEkqHs1o="
   },
   "kgamma": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kgamma-6.2.0.tar.xz",
-    "hash": "sha256-UkQ4SuKNkrBVXpxn1ZlWRv+bEDces2sH3RS5NHeebPw="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kgamma-6.2.1.tar.xz",
+    "hash": "sha256-PPdzDPFg/WjbNyY++t62BX8fslrfGc2OXoZfS4ju4JE="
   },
   "kglobalacceld": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kglobalacceld-6.2.0.tar.xz",
-    "hash": "sha256-IVdJJXXA2Cn8kWJMBxpNK4EfrJzMZDDxScHdB4ZuTXw="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kglobalacceld-6.2.1.tar.xz",
+    "hash": "sha256-wTPtjyZ/jkDiAp/xh++zByDwPJ5fXk2ozYXaCgDJ7dQ="
   },
   "kinfocenter": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kinfocenter-6.2.0.tar.xz",
-    "hash": "sha256-UIcw97RNyFuk5nyvUmGZUozvzz3WA/YoCRepMOD+Bsw="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kinfocenter-6.2.1.tar.xz",
+    "hash": "sha256-UEFi5sm6kfPRrwiY3r4rapw/UVv/tYkifnOZB7aAYOs="
   },
   "kmenuedit": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kmenuedit-6.2.0.tar.xz",
-    "hash": "sha256-IWLv11QSj7BnSgZQbziyT+mEWVvbkoqfpwDmoG8ED/c="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kmenuedit-6.2.1.tar.xz",
+    "hash": "sha256-wRQpdz3j5Z6q5ZWNHHy+ul5o37oObguttYiPFaZSyRE="
   },
   "kpipewire": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kpipewire-6.2.0.tar.xz",
-    "hash": "sha256-csB+bGYItsXqokYNl1v5BHSJZR+wXeXltUCHZSn0JbA="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kpipewire-6.2.1.tar.xz",
+    "hash": "sha256-FnXi8G4gZhpdd0AFM9VSoyotbcwtntoCvKjlrbvCQ8g="
   },
   "krdp": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/krdp-6.2.0.tar.xz",
-    "hash": "sha256-vln3THuq4hQ79bL/dyKjku1I413ELk/ZtvtqgenfSpo="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/krdp-6.2.1.tar.xz",
+    "hash": "sha256-kPS/BBkVS00WEyy5b0G7DUk+U/klPkIZyM5taSW2I48="
   },
   "kscreen": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kscreen-6.2.0.tar.xz",
-    "hash": "sha256-ClFDHs9PrEhtNWb4npjE0uS8mqjRprAeieXcYP8f5fI="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kscreen-6.2.1.tar.xz",
+    "hash": "sha256-PjKubDeHF4qJgxjALVrqmzQe6M4pIgc/6s9Nq+P0lM8="
   },
   "kscreenlocker": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kscreenlocker-6.2.0.tar.xz",
-    "hash": "sha256-m/QE/7DX19wZayWIrl9HP9he6t58svVkAOORBsEUfxc="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kscreenlocker-6.2.1.tar.xz",
+    "hash": "sha256-w6FzDNdeyPh+2kybWy9JHVnZiz0GyT98NyHupWkLYBk="
   },
   "ksshaskpass": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/ksshaskpass-6.2.0.tar.xz",
-    "hash": "sha256-KimJtRX9HEooG3ujda8H2gdObgYh1nyLrEhvKCBx3Bg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/ksshaskpass-6.2.1.tar.xz",
+    "hash": "sha256-ucB2+ryf+87xcu7ChMGovek7u7YNfefqSqyLxS4ay3I="
   },
   "ksystemstats": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/ksystemstats-6.2.0.tar.xz",
-    "hash": "sha256-BYFdAazbGZwFL6mUxI9J9pS0NWp/wj7/OLsAYUrkaH4="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/ksystemstats-6.2.1.tar.xz",
+    "hash": "sha256-wxmKliFrSOh1Tl38cKj2da97Nd7z/gY/cnBEg51FoHM="
   },
   "kwallet-pam": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kwallet-pam-6.2.0.tar.xz",
-    "hash": "sha256-WB2stm4jqtsUVo0Dr8fgEq2QkpInexkti2jsHNQnue0="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwallet-pam-6.2.1.tar.xz",
+    "hash": "sha256-R6vvzbF5B1qA63EMeWzb4ts0MvBb3jbvgallnBK+jzI="
   },
   "kwayland": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kwayland-6.2.0.tar.xz",
-    "hash": "sha256-f/4MKx+CMVtiJsUM+3UuZzjldvv3C3KW0XF7PYYiYkQ="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwayland-6.2.1.tar.xz",
+    "hash": "sha256-veB00J2Wx0SEFmR8RP8+1HulVGA1OzLAD1UCjqjqDHw="
   },
   "kwayland-integration": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kwayland-integration-6.2.0.tar.xz",
-    "hash": "sha256-aue6XsXwZfNmA8BhI0HdvQ2URbcvxvumtiy+3NT6n/A="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwayland-integration-6.2.1.tar.xz",
+    "hash": "sha256-/L3qETy8AqWynHrVApoLxwXctp+3TTojZDfUebwrV2c="
   },
   "kwin": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kwin-6.2.0.tar.xz",
-    "hash": "sha256-iuiFLkjAQulvmOdqi2f36U8dYBk5M2+6f424tDvy/Lo="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwin-6.2.1.tar.xz",
+    "hash": "sha256-R4pl0v2xeMHx4kzwy5spDirjfFeP2JwHjDORwz+JU50="
   },
   "kwrited": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/kwrited-6.2.0.tar.xz",
-    "hash": "sha256-S0iQY3ApuNsF/4DjIl2NjXipW7RIAqpG1SauJ4T1YCk="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/kwrited-6.2.1.tar.xz",
+    "hash": "sha256-0jTymV4c3aokfGkZO9qqrdfQYJLX8E8aDyzmELHb2/8="
   },
   "layer-shell-qt": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/layer-shell-qt-6.2.0.tar.xz",
-    "hash": "sha256-U5DReOf2UW1pHtqoX86cvM/gYM6lc6vGULtAZoeOsv4="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/layer-shell-qt-6.2.1.tar.xz",
+    "hash": "sha256-EehtMH+Z6aeGl/TQtLEVKOSgliKCZdxm5Y8pnmw5eUM="
   },
   "libkscreen": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/libkscreen-6.2.0.tar.xz",
-    "hash": "sha256-tgGHOEWwUEaQ0hJIWRwa0qmbvONdvqx0fFdcwyHE1IU="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/libkscreen-6.2.1.tar.xz",
+    "hash": "sha256-DPkTb8p5t2fUzaWnBOLaBQdPBfKb/+FUr8IOYz2vLtQ="
   },
   "libksysguard": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/libksysguard-6.2.0.tar.xz",
-    "hash": "sha256-AoapDQrhqFbv7AXNOjS2lfslIaO1tWry2QDBmVAigng="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/libksysguard-6.2.1.tar.xz",
+    "hash": "sha256-I0yghbqbFGep148OJ79Zwh4AZintLZ43Mvhy/iLhKYM="
   },
   "libplasma": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/libplasma-6.2.0.tar.xz",
-    "hash": "sha256-dWocsBUTygSQagecwoAtym9PYQ8xkmGRmz1eJb1P2pg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/libplasma-6.2.1.tar.xz",
+    "hash": "sha256-i6+pBIt0Pe7PWVpjqQeo5vtL1OnLF6rDNgaPp7l7CpM="
   },
   "milou": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/milou-6.2.0.tar.xz",
-    "hash": "sha256-sfG04T+0BHZTGzpj52aiPvd5TeG4YgJCtMUatEX5scU="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/milou-6.2.1.tar.xz",
+    "hash": "sha256-cVwQrD0e9MbNYwrrlqWsIfkSA5qbLb5/GrzzeT0PjNI="
   },
   "ocean-sound-theme": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/ocean-sound-theme-6.2.0.tar.xz",
-    "hash": "sha256-nfu3FnlbjGBdQJkqCznrKny5w+x9P1KROZEBiHJUM4M="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/ocean-sound-theme-6.2.1.tar.xz",
+    "hash": "sha256-VBNKaaOPUzHM41ZwBPPGfU133ows7qc1llRxUxQvvNw="
   },
   "oxygen": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/oxygen-6.2.0.tar.xz",
-    "hash": "sha256-6CrJmGQZ7b/Y6ms+ganF3UajbtPNlCp002RLY2Xsy2A="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/oxygen-6.2.1.tar.xz",
+    "hash": "sha256-bGvSFwQGLi6HsBHaM/G3Tn8JSWdfSHv8KQ0aMmY0Cyo="
   },
   "oxygen-sounds": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/oxygen-sounds-6.2.0.tar.xz",
-    "hash": "sha256-POFicpHQBgUEaRQVcY8rrpc/N85X3kjoGjcnV84IEqE="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/oxygen-sounds-6.2.1.tar.xz",
+    "hash": "sha256-DiDGF8hVzS/ciZBepYZfR5cz7QSWfNkPmIjp4ahGrak="
   },
   "plasma5support": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma5support-6.2.0.tar.xz",
-    "hash": "sha256-RutPXZQHfEbCS0lLuuLldJtbX3zB227ykjuBEq5q5Y0="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma5support-6.2.1.tar.xz",
+    "hash": "sha256-TqYzU5ac5euPpfvNPwN4dBqVF+uBp4HNWPYRUztWTns="
   },
   "plasma-activities": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-activities-6.2.0.tar.xz",
-    "hash": "sha256-Ks6SrGSy6jGLBQNF1RSgOsD5D6JlhogsHZtBZv4A8tc="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-activities-6.2.1.tar.xz",
+    "hash": "sha256-nzufWkr0aqoK7o55Bd8gdHtGyDjWme+niHbD6g0hRtI="
   },
   "plasma-activities-stats": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-activities-stats-6.2.0.tar.xz",
-    "hash": "sha256-IV13KFN7iQofMZ8TyqYDjALcTj5k2Zz0DOCPyC9GXf0="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-activities-stats-6.2.1.tar.xz",
+    "hash": "sha256-cGzkdptOthQLCXVcaIp9y2QtF5G0ceK2JZNciTxKhqM="
   },
   "plasma-browser-integration": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-browser-integration-6.2.0.tar.xz",
-    "hash": "sha256-kdWWz9iRtEwQxd14YuLJWs2nUm/pqfAY6UaDbBdFCmg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-browser-integration-6.2.1.tar.xz",
+    "hash": "sha256-B1j2IJ2myCSpl47vlCfRvz2WGHsfz8MZqMBggr5x7So="
   },
   "plasma-desktop": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-desktop-6.2.0.tar.xz",
-    "hash": "sha256-DqOOILnEFjhX25IOqAyXQKKeVhiGtf658g+ThZhpJwk="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-desktop-6.2.1.tar.xz",
+    "hash": "sha256-HU/oDE89jrdlZBKV2yjrkXOwdvBbgGZhfHumOig7v7c="
   },
   "plasma-dialer": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-dialer-6.2.0.tar.xz",
-    "hash": "sha256-72JH0C2xAyJSHlLnHpyUKR8Hq92vFvCEYTyN0298qs4="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-dialer-6.2.1.tar.xz",
+    "hash": "sha256-ujia8MeIN6TVvcJx8Vm3s5GTnTV4ezhTEu5eVSh2YKE="
   },
   "plasma-disks": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-disks-6.2.0.tar.xz",
-    "hash": "sha256-WB+6e5c5eFNELpID4CzF/mAHofbWAgvTODdR16cNK6E="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-disks-6.2.1.tar.xz",
+    "hash": "sha256-wDvWjl42z5Pakn+S3GDLRLh0qQbJPSoWASVjNTD/wQo="
   },
   "plasma-firewall": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-firewall-6.2.0.tar.xz",
-    "hash": "sha256-Wf0FeabJkT+XRm675WKwDCe1kNnDh0wjnIpR/mGQPmU="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-firewall-6.2.1.tar.xz",
+    "hash": "sha256-riGK+t5sH8/stNSpeBH7ESWtVXtXopimeZ/GPerooG0="
   },
   "plasma-integration": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-integration-6.2.0.tar.xz",
-    "hash": "sha256-3NEKDIQYUk5mxup7+6TeTU8gRp20cLQaUK4g41npt2g="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-integration-6.2.1.tar.xz",
+    "hash": "sha256-pOorneCR1C/896p3jDvirc68V7gqH142EG8DberdM+k="
   },
   "plasma-mobile": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-mobile-6.2.0.tar.xz",
-    "hash": "sha256-9ZPYZEUL+xB5YFwXI7KC5AFc+3eg6zN2SIx3DwS3nUg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-mobile-6.2.1.tar.xz",
+    "hash": "sha256-LjH5TzwBDwdgZjBVapOZt8bNMjpnq1ELJZov+udCvyQ="
   },
   "plasma-nano": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-nano-6.2.0.tar.xz",
-    "hash": "sha256-Kt3NB/z3yoYx+uK5sImgH4t7WcBGLOQNGyvnu57vvTg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-nano-6.2.1.tar.xz",
+    "hash": "sha256-MK/GCxMpTCxzVvo60paZSrkmoIbomFHHA8jq/fU5ZN0="
   },
   "plasma-nm": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-nm-6.2.0.tar.xz",
-    "hash": "sha256-znIAir8XVV0bIPZkgP8hmSp8RLJs8FahM/0tLudCHnU="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-nm-6.2.1.tar.xz",
+    "hash": "sha256-2XUnnwYRUQ3YAl407uJBnnx37poD9+l7tW2t5po+hyg="
   },
   "plasma-pa": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-pa-6.2.0.tar.xz",
-    "hash": "sha256-imSTF32dgj90f+kXrMO8hZxhxP6dOt15mrfxlDTZmSA="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-pa-6.2.1.tar.xz",
+    "hash": "sha256-9k5vtxJClgia3YnWz0P3YWWFTNvNwiz/MbAsxoBugu0="
   },
   "plasma-sdk": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-sdk-6.2.0.tar.xz",
-    "hash": "sha256-2KGwAi0WA19xOTqjXoFrweLW3DuxrXaUg9RYnot4whY="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-sdk-6.2.1.tar.xz",
+    "hash": "sha256-+0RVKwsk5fGlA7J8gIQ6cW+6+sxqwMjM44VT8V9wkxw="
   },
   "plasma-systemmonitor": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-systemmonitor-6.2.0.tar.xz",
-    "hash": "sha256-lZg9xBp/JffAv+gYUse4CPIX1ti+u10UC9QgWFloWhc="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-systemmonitor-6.2.1.tar.xz",
+    "hash": "sha256-bte/HWDba4Kcxz2bZua6PDnopOqsxnWP+/FF8uVkqZo="
   },
   "plasma-thunderbolt": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-thunderbolt-6.2.0.tar.xz",
-    "hash": "sha256-HNx2MAPiAReOUm9Iww32UPN6i04BbSWl6YObvOlNzjo="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-thunderbolt-6.2.1.tar.xz",
+    "hash": "sha256-rFT3T7wBz77WWTQT6Pat29QgYz6ZGnKa9zjlpTR9QdU="
   },
   "plasma-vault": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-vault-6.2.0.tar.xz",
-    "hash": "sha256-wfA9G2uP3zkYeQ9glmToD4ug+KxJ/uThU8uHhebdJ5c="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-vault-6.2.1.tar.xz",
+    "hash": "sha256-eXYlKEZcvY468Pt1/aGE3G3V0J32C0hwECf6LO7JaI8="
   },
   "plasma-welcome": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-welcome-6.2.0.tar.xz",
-    "hash": "sha256-Z4JAbVZDdFlT3oKxsfWKRKb4VMLX4NZ10DfmM3f1UtU="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-welcome-6.2.1.tar.xz",
+    "hash": "sha256-oKvYKyCe27g7Qx+GN2R4nGtS4WoXp3fA+Oz0rtWRFPw="
   },
   "plasma-workspace": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-workspace-6.2.0.tar.xz",
-    "hash": "sha256-LUJoy651djG+V9adNPwCyNAgR2JRU3DJZ57LKqKv3zM="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-workspace-6.2.1.tar.xz",
+    "hash": "sha256-eKrVJIqTcaYHYLyz/HMsGWKqjGNLQkhHZJaJn4FUwi4="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plasma-workspace-wallpapers-6.2.0.tar.xz",
-    "hash": "sha256-gkGYLJjEMRAafDOVjPIbn3BjsNsR8GZjpyMl9QEPnAE="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plasma-workspace-wallpapers-6.2.1.tar.xz",
+    "hash": "sha256-XMbV/NJl6uAoWzqbfPoarLYhmr6PcWVqKCTNPuPk8iE="
   },
   "plymouth-kcm": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/plymouth-kcm-6.2.0.tar.xz",
-    "hash": "sha256-+iOqC1pu73bLS1o0mgJ/LmahOyLi2/Wyv8erqwp48a4="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/plymouth-kcm-6.2.1.tar.xz",
+    "hash": "sha256-FZ7i2PFpxiB67lyPcFrelSEg6CRq74Ir9v5lFn/HBhE="
   },
   "polkit-kde-agent-1": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/polkit-kde-agent-1-6.2.0.tar.xz",
-    "hash": "sha256-xmUMV95OHVnMUUjtsrjX8XpmwgeFYT7DBTUXSnttyxA="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/polkit-kde-agent-1-6.2.1.tar.xz",
+    "hash": "sha256-lwPpP9tpu9qVNBjXSN7b8loWr9EW/FCZ6Kaht+QQEsc="
   },
   "powerdevil": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/powerdevil-6.2.0.tar.xz",
-    "hash": "sha256-g8H9VRF3V6i0xEUqLzBH2PQqzFTzfsBFBloo2SZBecI="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/powerdevil-6.2.1.tar.xz",
+    "hash": "sha256-W/oGj6MfEYeE5oHrl7nEn1qANMBiiwmcAFL9+xKcPmU="
   },
   "print-manager": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/print-manager-6.2.0.tar.xz",
-    "hash": "sha256-jIJw8gzMzpSxOpWDDSenIwNT5dj49SSfZ7eMg2Ey+M0="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/print-manager-6.2.1.tar.xz",
+    "hash": "sha256-hQCsuZ1WSvNNT34FhZy7/+kWQcPXifJ4lAKRyCgMc88="
   },
   "qqc2-breeze-style": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/qqc2-breeze-style-6.2.0.tar.xz",
-    "hash": "sha256-EZf7M1ZWzIWpkpTpWi8B9DaI7d9UWNqSoUTnthgrVJg="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/qqc2-breeze-style-6.2.1.tar.xz",
+    "hash": "sha256-dkvHgbyPufm5PPoANCQcdv/5TbHI9ODrLsZUJQKoAls="
   },
   "sddm-kcm": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/sddm-kcm-6.2.0.tar.xz",
-    "hash": "sha256-1cbMmMGQeJ0biG26gUA5ZYjq1hJTQc9SMa35WmNohR8="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/sddm-kcm-6.2.1.tar.xz",
+    "hash": "sha256-Wl0xBiI20kFl9FfriCn1RmydKu9KpqnzWG+CU9ZTv8E="
   },
   "spacebar": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/spacebar-6.2.0.tar.xz",
-    "hash": "sha256-ImSDTUR5JxmDsCQ2xls8GlLJf5jxBkD2g4mue5zqHYc="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/spacebar-6.2.1.tar.xz",
+    "hash": "sha256-5ueaEVK3AJNGCBWpg4e4jqgZNC5h85NT6V3/SiAen1U="
   },
   "systemsettings": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/systemsettings-6.2.0.tar.xz",
-    "hash": "sha256-a0Z17dRxf3yojRdwBpbDiHP/RrP5Bj7Pp8wgfrBOuuA="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/systemsettings-6.2.1.tar.xz",
+    "hash": "sha256-HgBl2eAAbnAvMmA0bXFujeJkyVQ3Hcw+91qBJnOAdbM="
   },
   "wacomtablet": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/wacomtablet-6.2.0.tar.xz",
-    "hash": "sha256-ml2fa6NyQ5BNTL+RyHSTsgV2vr0linXB9mCTs3YuXeM="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/wacomtablet-6.2.1.tar.xz",
+    "hash": "sha256-1L0/lWFH0mocuOc5cbEk98FdpGaFOYdnPEJLLNCkJhA="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.2.0",
-    "url": "mirror://kde/stable/plasma/6.2.0/xdg-desktop-portal-kde-6.2.0.tar.xz",
-    "hash": "sha256-gAaExbvNvUHbyL/LqO2ponoNufD3IJnRgkb7eUB2T/w="
+    "version": "6.2.1",
+    "url": "mirror://kde/stable/plasma/6.2.1/xdg-desktop-portal-kde-6.2.1.tar.xz",
+    "hash": "sha256-hDT9KRapOI2ePorKjysW0MrVJonsPmuboRY9XzVmP28="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index adca5b460e56..2dd596efffa5 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -2,6 +2,7 @@
   lib,
   mkKdeDerivation,
   substituteAll,
+  dbus,
   fontconfig,
   xorg,
   lsof,
@@ -23,6 +24,7 @@ mkKdeDerivation {
   patches = [
     (substituteAll {
       src = ./dependency-paths.patch;
+      dbus-send = lib.getExe' dbus "dbus-send";
       fc-match = lib.getExe' fontconfig "fc-match";
       lsof = lib.getExe lsof;
       qdbus = lib.getExe' qttools "qdbus";
diff --git a/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch b/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
index 65664d363b3d..62661da5165e 100644
--- a/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
+++ b/pkgs/kde/plasma/plasma-workspace/dependency-paths.patch
@@ -1,5 +1,5 @@
 diff --git a/applets/devicenotifier/plugin/deviceerrormonitor_p.cpp b/applets/devicenotifier/plugin/deviceerrormonitor_p.cpp
-index 7e0c48a00e..fdc8b009f4 100644
+index 8c2bc13a74..7b3cd72363 100644
 --- a/applets/devicenotifier/plugin/deviceerrormonitor_p.cpp
 +++ b/applets/devicenotifier/plugin/deviceerrormonitor_p.cpp
 @@ -155,7 +155,7 @@ void DeviceErrorMonitor::queryBlockingApps(const QString &devicePath)
@@ -51,7 +51,7 @@ index f5034455c9..8ea57813a1 100644
  
  void CFcQuery::procExited()
 diff --git a/kcms/krdb/krdb.cpp b/kcms/krdb/krdb.cpp
-index eefa0d36a0..76afd0c418 100644
+index 39bcb7317d..b0363afde9 100644
 --- a/kcms/krdb/krdb.cpp
 +++ b/kcms/krdb/krdb.cpp
 @@ -423,7 +423,7 @@ void runRdb(unsigned int flags)
@@ -135,13 +135,13 @@ index 4d31c6f408..17418b1ff7 100644
      }
      return p;
 diff --git a/startkde/systemd/plasma-ksplash-ready.service.in b/startkde/systemd/plasma-ksplash-ready.service.in
-index 3f6744f378..c51266794d 100644
+index 0bd88e6c92..eb1e304d37 100644
 --- a/startkde/systemd/plasma-ksplash-ready.service.in
 +++ b/startkde/systemd/plasma-ksplash-ready.service.in
 @@ -6,5 +6,5 @@ PartOf=graphical-session.target
  
  [Service]
  Type=oneshot
--ExecStart=-@QtBinariesDir@/qdbus org.kde.KSplash /KSplash org.kde.KSplash.setStage ready
-+ExecStart=-@qdbus@ org.kde.KSplash /KSplash org.kde.KSplash.setStage ready
+-ExecStart=dbus-send --session  --reply-timeout=1 --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
++ExecStart=@dbus-send@ --session  --reply-timeout=1 --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
  Slice=session.slice
