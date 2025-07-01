From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.4.1 -> 6.4.2
Date: Tue, 01 Jul 2025 14:43:32 +0000
Message-ID: <421522.patch.a1a9a62a6893@nixpkgs.nixlore.dev>
In-Reply-To: <421522@nixpkgs.nixlore.dev>
References: <421522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421522/commits/a1a9a62a6893b365e9426d4e9d007720d70d2111
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 414 ++++++++++++-------------
 1 file changed, 207 insertions(+), 207 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index c41e5437e303..b955a9b6aa59 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,347 +1,347 @@
 {
   "aurorae": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/aurorae-6.4.1.tar.xz",
-    "hash": "sha256-4hZ73nLjVc0AZXOeqNLNnR3z9D6beAn8VwKzs1K7/WU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/aurorae-6.4.2.tar.xz",
+    "hash": "sha256-nYjOtnMItAk8aisnEz6Aj5dM+XMUR/rO9y7hO19CTVE="
   },
   "bluedevil": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/bluedevil-6.4.1.tar.xz",
-    "hash": "sha256-mtR03dabzoVJgNMEL96JBb2UBZ/aqoAEJcds12J+Bu8="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/bluedevil-6.4.2.tar.xz",
+    "hash": "sha256-JTvWMwWrK3Y5H+ynIfc1trrmxcE3mRZLjKoJ+/o6DgY="
   },
   "breeze": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/breeze-6.4.1.tar.xz",
-    "hash": "sha256-T+AIX/ohsuOu9J3E5chi8i7xM5WpaBOHqZAwh0PwHFU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/breeze-6.4.2.tar.xz",
+    "hash": "sha256-RgerRR0NFfDQgVJD0H/V9XCZhffrK+8b9MoWkbRwqrU="
   },
   "breeze-grub": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/breeze-grub-6.4.1.tar.xz",
-    "hash": "sha256-c6yyJ5vbMtXpeqeHha4P6vBuQnQTtNvR3LZbu9zacwM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/breeze-grub-6.4.2.tar.xz",
+    "hash": "sha256-kqyaSHIcRgVBajz+LxVvE1e47YDliZq0jTe0X17roCU="
   },
   "breeze-gtk": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/breeze-gtk-6.4.1.tar.xz",
-    "hash": "sha256-4Qj+nLx2oPUf2N+cYw05l4o8H7bPrznZqy9VVJRie1g="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/breeze-gtk-6.4.2.tar.xz",
+    "hash": "sha256-SOW1KpUXZGGlO9U7P+lRPEycJxVcrW+IMMeLzEA8to0="
   },
   "breeze-plymouth": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/breeze-plymouth-6.4.1.tar.xz",
-    "hash": "sha256-JSE/12TBsME2nbqFASXjsC2ZkKuQwcZ0PKodCHy3BkU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/breeze-plymouth-6.4.2.tar.xz",
+    "hash": "sha256-/V6zHc9mCS2kgceXyHKGWQcAA961ldyVxP6jvf9K3T4="
   },
   "discover": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/discover-6.4.1.tar.xz",
-    "hash": "sha256-80zqQ4qKCuC7b9E+QWTUnHoqmFfiBDAMzCdvLV+JgjA="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/discover-6.4.2.tar.xz",
+    "hash": "sha256-8d21G83ZgV3CIsAtKZQkkk2lQbOpGiy/lye9GyDb1RU="
   },
   "drkonqi": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/drkonqi-6.4.1.tar.xz",
-    "hash": "sha256-REnekqvM46h7RyeWQffxcmqo0C5vMVSPDzJ3ks6C/UM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/drkonqi-6.4.2.tar.xz",
+    "hash": "sha256-xYlgsRuheAqPOTMgJRcmJJSkDHPQQeu/5tdsFBdAbJ0="
   },
   "flatpak-kcm": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/flatpak-kcm-6.4.1.tar.xz",
-    "hash": "sha256-27UINtKXUF5efF/LKeIrb/IbUtBE7gf4QriZlMXapd4="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/flatpak-kcm-6.4.2.tar.xz",
+    "hash": "sha256-FA48nX/qzO76aQHFXchyKBr5t81YzzZlU4kVB9RXnAQ="
   },
   "kactivitymanagerd": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kactivitymanagerd-6.4.1.tar.xz",
-    "hash": "sha256-tt1cG4TT0ucNt58W7O/iOsr1PEX9XCursu6ZS0ZsrJk="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kactivitymanagerd-6.4.2.tar.xz",
+    "hash": "sha256-GraFQCR7IHrhS+Rkd7YEqOj/A9qwB+n84WDSMP6DtsM="
   },
   "kde-cli-tools": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kde-cli-tools-6.4.1.tar.xz",
-    "hash": "sha256-LZCrDANPudKBZ1Dams45twi3EtP3NBZj67v+iNWwLKQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kde-cli-tools-6.4.2.tar.xz",
+    "hash": "sha256-9iJhUETVIxqayTNJalCbRaZ54vT3arlUHa8ZoP7c76o="
   },
   "kde-gtk-config": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kde-gtk-config-6.4.1.tar.xz",
-    "hash": "sha256-S79X5NeYqJnD8SM1BClZrvz11q81SwSJXk6N3ujIxD4="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kde-gtk-config-6.4.2.tar.xz",
+    "hash": "sha256-b6XWoEX0eRaRm9wY8eJxR2PwXmIOtaJjqMqU1weVIVQ="
   },
   "kdecoration": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kdecoration-6.4.1.tar.xz",
-    "hash": "sha256-obRAHtr3/iFjw+HKtUjZPDExlXuFNPISSe787uSW4SI="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kdecoration-6.4.2.tar.xz",
+    "hash": "sha256-16vnPcCTBFPxl7egIvwZPNESwlSvKccvMWq/517nXzM="
   },
   "kdeplasma-addons": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kdeplasma-addons-6.4.1.tar.xz",
-    "hash": "sha256-iUv51ID9vwo+AFczkVNaQemlfO5yP7rQ+NosFtKZ0vY="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kdeplasma-addons-6.4.2.tar.xz",
+    "hash": "sha256-3d+FtyjfgE6jngJFLjVc7RlrGjXrjp2dcbdH+JzBZsE="
   },
   "kgamma": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kgamma-6.4.1.tar.xz",
-    "hash": "sha256-zClBxUYyHA9ACHqB4sPY1E6jhFA0wWQXmmOEtU7w+5A="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kgamma-6.4.2.tar.xz",
+    "hash": "sha256-/4JZiLpURND+5uM4xkPX0x230fNb4txizmf27oAcjxs="
   },
   "kglobalacceld": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kglobalacceld-6.4.1.tar.xz",
-    "hash": "sha256-PuOK9MlVHeZAoYZ9J4NS2BcUaSz3AAwg0Z3CYuBL9DM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kglobalacceld-6.4.2.tar.xz",
+    "hash": "sha256-n3yiUzquPVzROJX0euB7/bpBZa8BzKpGDWRbPE0qUeQ="
   },
   "kinfocenter": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kinfocenter-6.4.1.tar.xz",
-    "hash": "sha256-IOr7rnikN/dnuLbpSTh1sjADP5dgRUcy6BBIPIISeSc="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kinfocenter-6.4.2.tar.xz",
+    "hash": "sha256-HSX/7XkEvbeuTS/1bUFztIoVOEy5cKeKFFEnhm3Rmdo="
   },
   "kmenuedit": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kmenuedit-6.4.1.tar.xz",
-    "hash": "sha256-VdsXXw897aYVS/sMchrfGD9jwTS3eFjJ+74IWK6cd3M="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kmenuedit-6.4.2.tar.xz",
+    "hash": "sha256-oA/YUDAP8IsXvZpS7Bno9pgiNE79oXc06GVaHL6qNSs="
   },
   "kpipewire": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kpipewire-6.4.1.tar.xz",
-    "hash": "sha256-Npbf0ZtT5e+h57xpDDggkZuLvcDXj5Z3nMOzGekDX+I="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kpipewire-6.4.2.tar.xz",
+    "hash": "sha256-1Z+L6VTSOsS58+0ovMWiLoquvq31HCg0SZt2lMqQzhw="
   },
   "krdp": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/krdp-6.4.1.tar.xz",
-    "hash": "sha256-zoGR8xXF9HBGuZh/Uv/wqI/8P51AmJ7yQj8QuY4sWMI="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/krdp-6.4.2.tar.xz",
+    "hash": "sha256-7PKlFzfhYOmo57hVcqLAAKk8e1k4spyVkRiasGJKC7Y="
   },
   "kscreen": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kscreen-6.4.1.tar.xz",
-    "hash": "sha256-w6KFacTwkt74RWTpFi64p/poGo9GWKFNgkNuohdU3Fs="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kscreen-6.4.2.tar.xz",
+    "hash": "sha256-dxpsShfDTbdii6tY7m0Zd9WO7iik05T7nsIIz3nnaBk="
   },
   "kscreenlocker": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kscreenlocker-6.4.1.tar.xz",
-    "hash": "sha256-yEnck5oFCibycDk/i1nouG1nGYOnUuAUr3yJoclVuSU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kscreenlocker-6.4.2.tar.xz",
+    "hash": "sha256-7yvIwvHw33XGd3jEIIpe4CwFRjVu+DUt0f/e6GcoPMQ="
   },
   "ksshaskpass": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/ksshaskpass-6.4.1.tar.xz",
-    "hash": "sha256-VJXbLUX5sqxQqBOC9+OMmauD1+o0rc9ysFwmDZ2KNDM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/ksshaskpass-6.4.2.tar.xz",
+    "hash": "sha256-bvOBEjnC7FBYWfbEg5J9bWmln72NbaQbOFqXfCMe//w="
   },
   "ksystemstats": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/ksystemstats-6.4.1.tar.xz",
-    "hash": "sha256-pwp0070kEW9gAQhrlCzJ1p91FPP1t8KgOC1dwoHn8Ko="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/ksystemstats-6.4.2.tar.xz",
+    "hash": "sha256-UWE07MisRse88JnVfYiJ6FbMzxo2EnWg0yxmzS9lwSQ="
   },
   "kwallet-pam": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwallet-pam-6.4.1.tar.xz",
-    "hash": "sha256-BNTXB1y5PKwQp+BQSDbZYcei7aTwiYe7UA+ScgApi3w="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwallet-pam-6.4.2.tar.xz",
+    "hash": "sha256-/FV4roYNdM52lc8LVhpyvPRzBjZpTY3r/BDIXpcpauk="
   },
   "kwayland": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwayland-6.4.1.tar.xz",
-    "hash": "sha256-f48oQSL/2kTF4dZEJ76QWcoj9an78JLiod5tQd5FhiU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwayland-6.4.2.tar.xz",
+    "hash": "sha256-go3ZwewydyFYPW8EpEE/CPb/2TUMUd4WmGNZqnDICNc="
   },
   "kwayland-integration": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwayland-integration-6.4.1.tar.xz",
-    "hash": "sha256-IQk2AksNGsr5zZOo94SjSBBhno6zVvaPAgVHU1QK5gs="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwayland-integration-6.4.2.tar.xz",
+    "hash": "sha256-P8Xp+/SqnXM0KeI+VBd6mYOj7SohH6IKGfUA1c/dJjc="
   },
   "kwin": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwin-6.4.1.tar.xz",
-    "hash": "sha256-1OQwbJbMLouoYw6sMjT7wIVoWwCrxeWvwsLBxsb8pNQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwin-6.4.2.tar.xz",
+    "hash": "sha256-HLAMYDuwENRQ4IvidDlBi+ZZlA6IWpCsTi9bxhrjtxs="
   },
   "kwin-x11": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwin-x11-6.4.1.tar.xz",
-    "hash": "sha256-eYy9ba9fstfr20lOaxLzmp7A4CWicjNiEhOWYUEgfAs="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwin-x11-6.4.2.tar.xz",
+    "hash": "sha256-bt+yBKGrmvmRvwV643bBJZUXDVkdCAFnS7pkFI1FLCM="
   },
   "kwrited": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/kwrited-6.4.1.tar.xz",
-    "hash": "sha256-qApe1F7WM/Fc86QrLZVmCNnmpaePJn3zOslqr8wg2NQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/kwrited-6.4.2.tar.xz",
+    "hash": "sha256-25fcbeRcNfwUY6kQe/0lYnUk3nwcAEQ0US2naWvPmWE="
   },
   "layer-shell-qt": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/layer-shell-qt-6.4.1.tar.xz",
-    "hash": "sha256-54HK3sALTDibkUPLOkDfd4iqTU0hHIhH9rm2UXbm6c4="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/layer-shell-qt-6.4.2.tar.xz",
+    "hash": "sha256-e+rQL1BufB763GFYjMUujtL6Rnyhg0hcO3KAwIpaYxI="
   },
   "libkscreen": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/libkscreen-6.4.1.tar.xz",
-    "hash": "sha256-dBU8GUDd7sCZuhIMenm7yzn/42NE581cQ2CHdq9bLRQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/libkscreen-6.4.2.tar.xz",
+    "hash": "sha256-c9+69sQ3pcHQH3aLTxQAcNBH+P7DBkQqzZOrVIN+wao="
   },
   "libksysguard": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/libksysguard-6.4.1.tar.xz",
-    "hash": "sha256-fDOUnb3MzuzjX779JEpESbI7UHHgytCC+RruZPeygeE="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/libksysguard-6.4.2.tar.xz",
+    "hash": "sha256-5XHYTNsLpcPePCabNKJ2aylMUjNwuiy3jW9OUqO7R9k="
   },
   "libplasma": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/libplasma-6.4.1.tar.xz",
-    "hash": "sha256-O6Tx+KmWix0zlWT5GzOBjoDmEt5+U0WREXJGlj0scXs="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/libplasma-6.4.2.tar.xz",
+    "hash": "sha256-qbtVMubvswgzx2teLg+xzhquVAvraBO2kWPSC5bVYKw="
   },
   "milou": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/milou-6.4.1.tar.xz",
-    "hash": "sha256-IZQ2nUxFpTe3kyK/3T7MUlL7Vd/Y968hA8j3t9ouUIA="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/milou-6.4.2.tar.xz",
+    "hash": "sha256-smV6I1WaG/+FqzC2svXS4anBSZ7Qrwla2oOthby1paY="
   },
   "ocean-sound-theme": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/ocean-sound-theme-6.4.1.tar.xz",
-    "hash": "sha256-o/ddckD0SKRnOT6xTxQxrAsFNf5JKYyf+hdLAFAJl/M="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/ocean-sound-theme-6.4.2.tar.xz",
+    "hash": "sha256-0bRaGlY/iK6lHMH2PjpREghMvNHwOEOU64qNkcXIpGY="
   },
   "oxygen": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/oxygen-6.4.1.tar.xz",
-    "hash": "sha256-b5siN5HxUR5v7sS2i6YDThJF4D6iHRMf4YxKhJdVRqU="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/oxygen-6.4.2.tar.xz",
+    "hash": "sha256-i70B4P5cAKMcyT+3u588rfgOn+iwzkQtupJOEQL2f/o="
   },
   "oxygen-sounds": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/oxygen-sounds-6.4.1.tar.xz",
-    "hash": "sha256-pv3YCBYyLq0GRdiJUQpUAh/UvYGEiBTfh1SM8m4HaD8="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/oxygen-sounds-6.4.2.tar.xz",
+    "hash": "sha256-EFCF+0JnJxQoDq9gzLL5/eVOj+81aGdKvnCwiXKPT30="
   },
   "plasma-activities": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-activities-6.4.1.tar.xz",
-    "hash": "sha256-DsBpK13LBfyC0ef3KFq4LaImndt9Axi49KYQONpE2WM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-activities-6.4.2.tar.xz",
+    "hash": "sha256-u8oDrGpqcZWLRCbVdexoI5klzT7Ry6W9Fxt+e4YFqNs="
   },
   "plasma-activities-stats": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-activities-stats-6.4.1.tar.xz",
-    "hash": "sha256-rfX0v6dY/0EwmXjvULv1/wpZbq+RNzhtS4cOe8wjMLc="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-activities-stats-6.4.2.tar.xz",
+    "hash": "sha256-xon1HSnwtlqRPm10ZIQ0fVFt+aFy8sUee8hcrecqjno="
   },
   "plasma-browser-integration": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-browser-integration-6.4.1.tar.xz",
-    "hash": "sha256-eqDYwMci6fdjuu9cFTp/iC9JDbz5lWPQRye3WcXC1jQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-browser-integration-6.4.2.tar.xz",
+    "hash": "sha256-y4W5WagRCb8qqC91gpsOGDPJtMBriBnDBPfKXjIPFUs="
   },
   "plasma-desktop": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-desktop-6.4.1.tar.xz",
-    "hash": "sha256-tc979WDIpK/1oSGc+kF6h2uYIHGju4AdKv9T2/GKBYQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-desktop-6.4.2.tar.xz",
+    "hash": "sha256-MpaRuS82jCIRRgRlDjnbkcY4cMgMDAjoU8agQNvTCoQ="
   },
   "plasma-dialer": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-dialer-6.4.1.tar.xz",
-    "hash": "sha256-8bIXU1QRiWxHwQ4cc99Zsp9mQwU8cdfuHWXqLiUr0Q4="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-dialer-6.4.2.tar.xz",
+    "hash": "sha256-l9UkW9yylvJCXNJ3NK/EYWpi6VYKwqEnv+WVxbfFJXs="
   },
   "plasma-disks": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-disks-6.4.1.tar.xz",
-    "hash": "sha256-yY+aDVMimCqQhJfXzAKGeCVIYle44lRi0ZfzNgEcUxQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-disks-6.4.2.tar.xz",
+    "hash": "sha256-cZvMFQpGJSsO8WT5CVELOMYusNsRrxYVbB0CbzNGWtk="
   },
   "plasma-firewall": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-firewall-6.4.1.tar.xz",
-    "hash": "sha256-ctXVNJPuOQGEf+Y8+XamjX9gGwh40spnBOhkoFwPv5w="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-firewall-6.4.2.tar.xz",
+    "hash": "sha256-cRXcGHF16e2KIvbbh2ZiE9jlyV2mbErjdxorvxy4VJs="
   },
   "plasma-integration": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-integration-6.4.1.tar.xz",
-    "hash": "sha256-EoE9sNZoVVBXAammIi5qUTpVV4kDJfEMofy/eH2R7eM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-integration-6.4.2.tar.xz",
+    "hash": "sha256-8LVs4ErhEXzA8ipypgAWT9IUiiW3553AxMUH+ImQpcw="
   },
   "plasma-mobile": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-mobile-6.4.1.tar.xz",
-    "hash": "sha256-+1ivtVRjh7bYN7rGEyNXTgywKBvKob3gH0KKzsWZ8xY="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-mobile-6.4.2.tar.xz",
+    "hash": "sha256-p5O7SWV+40IhLQuCCOz+6uyArVzZZA2fBBQi6fkcn2A="
   },
   "plasma-nano": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-nano-6.4.1.tar.xz",
-    "hash": "sha256-dg9AAdpOMJqWH27gpbl+df+cyzLwQgcLNAz/cHhbMRM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-nano-6.4.2.tar.xz",
+    "hash": "sha256-HqL2PEcuL+2bwgun0Om7MIDBToMCn/htFwaIopjwqCM="
   },
   "plasma-nm": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-nm-6.4.1.tar.xz",
-    "hash": "sha256-UdwzjlHWBuEx9OM9T7e7KOrYpJzWikYiUtySClkRHFA="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-nm-6.4.2.tar.xz",
+    "hash": "sha256-eG+s60HArZEuBcVHgO2TMcQBlwf7EdzZBPGBOi/Wh2k="
   },
   "plasma-pa": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-pa-6.4.1.tar.xz",
-    "hash": "sha256-C3lyY/Ug3n1zgbcFsW1e/Ul2ZMTzdhoty6k8axxKttE="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-pa-6.4.2.tar.xz",
+    "hash": "sha256-V9cdQErXnobcEB4o5+g7j0xtvYJb4dsi8pr4Gi2izUU="
   },
   "plasma-sdk": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-sdk-6.4.1.tar.xz",
-    "hash": "sha256-c6hlAmveq0XI9ItQrGVvDmJrsEE+dkfAFtkGi8sPVEY="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-sdk-6.4.2.tar.xz",
+    "hash": "sha256-5/DiYmnWxPI5LYWhtoWY7dH9TAcRZbeiWklv2+WgOeE="
   },
   "plasma-systemmonitor": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-systemmonitor-6.4.1.tar.xz",
-    "hash": "sha256-sYENMpuBrDWvynX1/yiHtyTi/HsfnFEBmLh8KcuL3l8="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-systemmonitor-6.4.2.tar.xz",
+    "hash": "sha256-pIZhYNvcVvp7hfSOYyZDuC1tNmdMdU+Zafzq3W8+pTg="
   },
   "plasma-thunderbolt": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-thunderbolt-6.4.1.tar.xz",
-    "hash": "sha256-FSxKrKBrV5HBGyBdehA+gGHcX/qt/3T0/Q8Zhc/Jzj0="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-thunderbolt-6.4.2.tar.xz",
+    "hash": "sha256-cNjE7N+ibccva7ZEctbcVRPKlPCCPYJpT/7sntWrOhY="
   },
   "plasma-vault": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-vault-6.4.1.tar.xz",
-    "hash": "sha256-ayOumkp28MaGltQ0awdjtD5STWBceFcNsy/RC4Znp2w="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-vault-6.4.2.tar.xz",
+    "hash": "sha256-vSk0YVkv57EkPPpFyH9bGRlrMN1/ADvlTzi2pIG/UZY="
   },
   "plasma-welcome": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-welcome-6.4.1.tar.xz",
-    "hash": "sha256-BpW/epqDX01kBq2bdjycyWwH14GVlMT1CIfrcnfnToA="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-welcome-6.4.2.tar.xz",
+    "hash": "sha256-bVfIrkRYph+2BXSwF1sup2bQ8oIhQiGU7xA8D7fsfIQ="
   },
   "plasma-workspace": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-workspace-6.4.1.tar.xz",
-    "hash": "sha256-IGe1OeV0Rbs1/DtYmk9feu4xVJkG4iDojYeQ168yruQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-workspace-6.4.2.tar.xz",
+    "hash": "sha256-7WV7457JvB1OW6TF5xe0q2g90nvs7Prvbn4gn3cbSFA="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma-workspace-wallpapers-6.4.1.tar.xz",
-    "hash": "sha256-ckXn4lj1YoL+IUJZ+ughSV78ArO5GqnWo58r7Z9eYdc="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma-workspace-wallpapers-6.4.2.tar.xz",
+    "hash": "sha256-06iVlvN2HWJ2wMvCaPerjrcjhhgvjTVovpvDy3bBm38="
   },
   "plasma5support": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plasma5support-6.4.1.tar.xz",
-    "hash": "sha256-EXo7m806Y96DcZ2U85o0zM9kOnFDXISlxQWwRERrjas="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plasma5support-6.4.2.tar.xz",
+    "hash": "sha256-JKB87/CDpqei2bQVKBJUkFBiPENO9zGRCZYwhaEUrvI="
   },
   "plymouth-kcm": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/plymouth-kcm-6.4.1.tar.xz",
-    "hash": "sha256-KL2d+x5qiAoCsJ3ylJLBbF+7KAU6oqe3wTao4+cGxF0="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/plymouth-kcm-6.4.2.tar.xz",
+    "hash": "sha256-3GQyiAKa9btFixXYPW0M/VwAzqajRUj+g6UsM9wrOpI="
   },
   "polkit-kde-agent-1": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/polkit-kde-agent-1-6.4.1.tar.xz",
-    "hash": "sha256-uxzAN3JTaDNEOdE9x94SxfUXs5g4XxyfUpVxpTkqkwI="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/polkit-kde-agent-1-6.4.2.tar.xz",
+    "hash": "sha256-Kq+ua00EgBjDmPSaFf+YchmDGu4i/sVNCPIHhjQXD5o="
   },
   "powerdevil": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/powerdevil-6.4.1.tar.xz",
-    "hash": "sha256-k+Q4HyU/npYHh/61/LhuoafA4peOOzAJrhkqhq5zRi8="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/powerdevil-6.4.2.tar.xz",
+    "hash": "sha256-y/ifJe/Iy4fEfFLrV1eBsjajU3lvcxcqQ7iNRBZixsU="
   },
   "print-manager": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/print-manager-6.4.1.tar.xz",
-    "hash": "sha256-kJbF8osp9hmb8Kzph2Nh8zZ7efII4FxKWTOdF9S8GfI="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/print-manager-6.4.2.tar.xz",
+    "hash": "sha256-brk+AAZa3hcTf/a0ruxIhltRSbz8Jff5xZPfTRoWaL0="
   },
   "qqc2-breeze-style": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/qqc2-breeze-style-6.4.1.tar.xz",
-    "hash": "sha256-YI/1NtUTVx861Kyv1JYOwLWiq/z/MZMhS6wnonR5a+c="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/qqc2-breeze-style-6.4.2.tar.xz",
+    "hash": "sha256-NuBbGyJ7W2WbiwuIbcNN/sIbCZJb707D5x7ygyXG7Ik="
   },
   "sddm-kcm": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/sddm-kcm-6.4.1.tar.xz",
-    "hash": "sha256-otENV7QyyCJ83OGTrbuVAAaaKrHY1kYsahgZknXLnsY="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/sddm-kcm-6.4.2.tar.xz",
+    "hash": "sha256-988F3cfix2M72eKaX92vpuCGB9ayA0dpqPSXTIuoR88="
   },
   "spacebar": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/spacebar-6.4.1.tar.xz",
-    "hash": "sha256-X/eec6cvsOSdE+PTQwPTRcqzP6T/IkdQWErePFJE/4k="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/spacebar-6.4.2.tar.xz",
+    "hash": "sha256-l9lAg3wc5aPXRM/q2jOTXblqjHrP+ALt0y+7r9Eei2E="
   },
   "spectacle": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/spectacle-6.4.1.tar.xz",
-    "hash": "sha256-VHuMxlFzCRYQSosTE1BIFOyn/mpavOJUwQs3/6GxPjQ="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/spectacle-6.4.2.tar.xz",
+    "hash": "sha256-GLHQt+JmgGZuuGorCQjDbZ4XpJizUpRNibkBGDkg4Ms="
   },
   "systemsettings": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/systemsettings-6.4.1.tar.xz",
-    "hash": "sha256-on8xKikqxMXD76GvcecMqDTX7I6PN6cQz4WuLXu+/5U="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/systemsettings-6.4.2.tar.xz",
+    "hash": "sha256-vFZoCu1tpn3qAmoLxgV0w/Olz6s5kxMZI7aY0oEC1gs="
   },
   "wacomtablet": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/wacomtablet-6.4.1.tar.xz",
-    "hash": "sha256-9n38GT270K5Rxt8IWb6HpNXtae4oO64HzpG0JF++4NE="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/wacomtablet-6.4.2.tar.xz",
+    "hash": "sha256-R+aPq/fLHjyXAqxhsaYJvPn4PEgJxD0Et23ln2ih9Nc="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.4.1",
-    "url": "mirror://kde/stable/plasma/6.4.1/xdg-desktop-portal-kde-6.4.1.tar.xz",
-    "hash": "sha256-HwHWKfaBjkiqas+D9YwH8N3z4b8qHstEgDr2XN4RlYM="
+    "version": "6.4.2",
+    "url": "mirror://kde/stable/plasma/6.4.2/xdg-desktop-portal-kde-6.4.2.tar.xz",
+    "hash": "sha256-K2dIB9KnhJN6C87wJxOVrYWjVHUlO6nxirotdtgzClM="
   }
 }
\ No newline at end of file
