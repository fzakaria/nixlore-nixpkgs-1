From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Plasma 6.4.2 -> 6.4.3
Date: Tue, 15 Jul 2025 11:16:50 +0000
Message-ID: <425392.patch.e23f2526c5b9@nixpkgs.nixlore.dev>
In-Reply-To: <425392@nixpkgs.nixlore.dev>
References: <425392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425392/commits/e23f2526c5b99d9eb0d3fccef7c27b13a35ce1e3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 414 ++++++++++++-------------
 1 file changed, 207 insertions(+), 207 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index b955a9b6aa59..8b266ee27c9b 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,347 +1,347 @@
 {
   "aurorae": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/aurorae-6.4.2.tar.xz",
-    "hash": "sha256-nYjOtnMItAk8aisnEz6Aj5dM+XMUR/rO9y7hO19CTVE="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/aurorae-6.4.3.tar.xz",
+    "hash": "sha256-pTMhyYqBgf5ek89ch76qxgkYwygN3Zg0JjBt+ucAlE8="
   },
   "bluedevil": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/bluedevil-6.4.2.tar.xz",
-    "hash": "sha256-JTvWMwWrK3Y5H+ynIfc1trrmxcE3mRZLjKoJ+/o6DgY="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/bluedevil-6.4.3.tar.xz",
+    "hash": "sha256-J2DbvT7nhc5JPTn49icvR52xhAdqbjDx9GRq+9jKMx0="
   },
   "breeze": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/breeze-6.4.2.tar.xz",
-    "hash": "sha256-RgerRR0NFfDQgVJD0H/V9XCZhffrK+8b9MoWkbRwqrU="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/breeze-6.4.3.tar.xz",
+    "hash": "sha256-AXotrfgDoMLRZ0ifW6TSoAEfxY/PGMXnb6b8IvSET78="
   },
   "breeze-grub": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/breeze-grub-6.4.2.tar.xz",
-    "hash": "sha256-kqyaSHIcRgVBajz+LxVvE1e47YDliZq0jTe0X17roCU="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/breeze-grub-6.4.3.tar.xz",
+    "hash": "sha256-TwGrZLiijF2jmRXq8D1vt8APFTugcbt2c8HbsEFvueo="
   },
   "breeze-gtk": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/breeze-gtk-6.4.2.tar.xz",
-    "hash": "sha256-SOW1KpUXZGGlO9U7P+lRPEycJxVcrW+IMMeLzEA8to0="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/breeze-gtk-6.4.3.tar.xz",
+    "hash": "sha256-25GtKkYllrxxXTCRsJ6Gx52gBgoTxqDeGwMk7wYO6AM="
   },
   "breeze-plymouth": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/breeze-plymouth-6.4.2.tar.xz",
-    "hash": "sha256-/V6zHc9mCS2kgceXyHKGWQcAA961ldyVxP6jvf9K3T4="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/breeze-plymouth-6.4.3.tar.xz",
+    "hash": "sha256-BE6qpzIkxyY0Sz1ZksfSilgNxIHAZdogN4KiD9qV3D8="
   },
   "discover": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/discover-6.4.2.tar.xz",
-    "hash": "sha256-8d21G83ZgV3CIsAtKZQkkk2lQbOpGiy/lye9GyDb1RU="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/discover-6.4.3.tar.xz",
+    "hash": "sha256-wt2COKqoyAGhLG8p1w8kRnutWSCcX8j66Xy7usRd3hA="
   },
   "drkonqi": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/drkonqi-6.4.2.tar.xz",
-    "hash": "sha256-xYlgsRuheAqPOTMgJRcmJJSkDHPQQeu/5tdsFBdAbJ0="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/drkonqi-6.4.3.tar.xz",
+    "hash": "sha256-OtmLG8xkIO1BVGQK+MsvRByndMrz2ajk2KufVTYJ+0M="
   },
   "flatpak-kcm": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/flatpak-kcm-6.4.2.tar.xz",
-    "hash": "sha256-FA48nX/qzO76aQHFXchyKBr5t81YzzZlU4kVB9RXnAQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/flatpak-kcm-6.4.3.tar.xz",
+    "hash": "sha256-K4VHWf0RJeRwYc2tOqFk4/7IvBAdS209H6LUkHdNITk="
   },
   "kactivitymanagerd": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kactivitymanagerd-6.4.2.tar.xz",
-    "hash": "sha256-GraFQCR7IHrhS+Rkd7YEqOj/A9qwB+n84WDSMP6DtsM="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kactivitymanagerd-6.4.3.tar.xz",
+    "hash": "sha256-6esrBjv8Rp1GWor73w7HagQQyj9o92ZsULUBIxW2pos="
   },
   "kde-cli-tools": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kde-cli-tools-6.4.2.tar.xz",
-    "hash": "sha256-9iJhUETVIxqayTNJalCbRaZ54vT3arlUHa8ZoP7c76o="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kde-cli-tools-6.4.3.tar.xz",
+    "hash": "sha256-1UzEL4yVXvgyKXZlWh7QA8yiS0LBqPUXvBwnzhevbig="
   },
   "kde-gtk-config": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kde-gtk-config-6.4.2.tar.xz",
-    "hash": "sha256-b6XWoEX0eRaRm9wY8eJxR2PwXmIOtaJjqMqU1weVIVQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kde-gtk-config-6.4.3.tar.xz",
+    "hash": "sha256-IvciU7yAG7F1e31Wqza7J5waElXviIytyVDFslWbWRI="
   },
   "kdecoration": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kdecoration-6.4.2.tar.xz",
-    "hash": "sha256-16vnPcCTBFPxl7egIvwZPNESwlSvKccvMWq/517nXzM="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kdecoration-6.4.3.tar.xz",
+    "hash": "sha256-vQ+ZvfSHqFnaixIn40QyWa0o6Q8RC9OnvOzDhv3teCQ="
   },
   "kdeplasma-addons": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kdeplasma-addons-6.4.2.tar.xz",
-    "hash": "sha256-3d+FtyjfgE6jngJFLjVc7RlrGjXrjp2dcbdH+JzBZsE="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kdeplasma-addons-6.4.3.tar.xz",
+    "hash": "sha256-fa2Rdv7pn06V9lc6qxgybu/2dCYJ6HObm1nC6fKq0Zs="
   },
   "kgamma": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kgamma-6.4.2.tar.xz",
-    "hash": "sha256-/4JZiLpURND+5uM4xkPX0x230fNb4txizmf27oAcjxs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kgamma-6.4.3.tar.xz",
+    "hash": "sha256-2F+G9v2bAXM5ViO1GKQGCVHBD3UGxWG5mYGOgZsT7A4="
   },
   "kglobalacceld": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kglobalacceld-6.4.2.tar.xz",
-    "hash": "sha256-n3yiUzquPVzROJX0euB7/bpBZa8BzKpGDWRbPE0qUeQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kglobalacceld-6.4.3.tar.xz",
+    "hash": "sha256-ppx4fhsTOtXpnz+D0aGVch8n5SAMxgzbpw2NwDrMQ3g="
   },
   "kinfocenter": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kinfocenter-6.4.2.tar.xz",
-    "hash": "sha256-HSX/7XkEvbeuTS/1bUFztIoVOEy5cKeKFFEnhm3Rmdo="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kinfocenter-6.4.3.tar.xz",
+    "hash": "sha256-TV9JlHB3KnS08in2dv63rv0S7CstNkWLhIPY3KOkink="
   },
   "kmenuedit": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kmenuedit-6.4.2.tar.xz",
-    "hash": "sha256-oA/YUDAP8IsXvZpS7Bno9pgiNE79oXc06GVaHL6qNSs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kmenuedit-6.4.3.tar.xz",
+    "hash": "sha256-lPsm7/zhhSQKiPgrv3VqaztvCi0FVlKcSien9iqnnIk="
   },
   "kpipewire": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kpipewire-6.4.2.tar.xz",
-    "hash": "sha256-1Z+L6VTSOsS58+0ovMWiLoquvq31HCg0SZt2lMqQzhw="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kpipewire-6.4.3.tar.xz",
+    "hash": "sha256-GGbZZs5hu4PtHUXcwNsai6kZcXYmgTaKM1fYZDj6lkI="
   },
   "krdp": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/krdp-6.4.2.tar.xz",
-    "hash": "sha256-7PKlFzfhYOmo57hVcqLAAKk8e1k4spyVkRiasGJKC7Y="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/krdp-6.4.3.tar.xz",
+    "hash": "sha256-sElQOTYg8Us1INxnboFjKjGI+S5Q2oTd4z8AgcWHt4c="
   },
   "kscreen": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kscreen-6.4.2.tar.xz",
-    "hash": "sha256-dxpsShfDTbdii6tY7m0Zd9WO7iik05T7nsIIz3nnaBk="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kscreen-6.4.3.tar.xz",
+    "hash": "sha256-N+9wMqITYpPP7OtB+u/1Jd6AxxGc2MhUEWuLMA76YKk="
   },
   "kscreenlocker": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kscreenlocker-6.4.2.tar.xz",
-    "hash": "sha256-7yvIwvHw33XGd3jEIIpe4CwFRjVu+DUt0f/e6GcoPMQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kscreenlocker-6.4.3.tar.xz",
+    "hash": "sha256-NEEXRCb9GFJMpZ+iJG+e6Zwx3sD9ieqnlwXmoy0dysM="
   },
   "ksshaskpass": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/ksshaskpass-6.4.2.tar.xz",
-    "hash": "sha256-bvOBEjnC7FBYWfbEg5J9bWmln72NbaQbOFqXfCMe//w="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/ksshaskpass-6.4.3.tar.xz",
+    "hash": "sha256-ll+JoBqpHAftW4rtK+NSH4jpiyLhJ3hG8SRAyXYLrxA="
   },
   "ksystemstats": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/ksystemstats-6.4.2.tar.xz",
-    "hash": "sha256-UWE07MisRse88JnVfYiJ6FbMzxo2EnWg0yxmzS9lwSQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/ksystemstats-6.4.3.tar.xz",
+    "hash": "sha256-DRvbUY/XI1VREPjcTtm1CbA7Jn5AzC1wlYevLEzo2gw="
   },
   "kwallet-pam": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwallet-pam-6.4.2.tar.xz",
-    "hash": "sha256-/FV4roYNdM52lc8LVhpyvPRzBjZpTY3r/BDIXpcpauk="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwallet-pam-6.4.3.tar.xz",
+    "hash": "sha256-CBUcoD57io52lpJ+Oq3DCVz0gIF0jJg3mNrDWrX9DN4="
   },
   "kwayland": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwayland-6.4.2.tar.xz",
-    "hash": "sha256-go3ZwewydyFYPW8EpEE/CPb/2TUMUd4WmGNZqnDICNc="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwayland-6.4.3.tar.xz",
+    "hash": "sha256-/1B9PENUB7ODHq0epj9t6mx3i6ah9bRYldX+xvXB+YI="
   },
   "kwayland-integration": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwayland-integration-6.4.2.tar.xz",
-    "hash": "sha256-P8Xp+/SqnXM0KeI+VBd6mYOj7SohH6IKGfUA1c/dJjc="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwayland-integration-6.4.3.tar.xz",
+    "hash": "sha256-m68hNOLTLp1NQXiU+mORH6lLyoYZjvjhbkYdWYm24tA="
   },
   "kwin": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwin-6.4.2.tar.xz",
-    "hash": "sha256-HLAMYDuwENRQ4IvidDlBi+ZZlA6IWpCsTi9bxhrjtxs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwin-6.4.3.tar.xz",
+    "hash": "sha256-oTVoyRjsp4A+tEo6J3i4YO3D8Ds2eXhRxPOu7tS1Aqg="
   },
   "kwin-x11": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwin-x11-6.4.2.tar.xz",
-    "hash": "sha256-bt+yBKGrmvmRvwV643bBJZUXDVkdCAFnS7pkFI1FLCM="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwin-x11-6.4.3.tar.xz",
+    "hash": "sha256-TytgGTlnwkoGe53agtWfgR9WY/V4PVngNCT8AoHM0Yg="
   },
   "kwrited": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/kwrited-6.4.2.tar.xz",
-    "hash": "sha256-25fcbeRcNfwUY6kQe/0lYnUk3nwcAEQ0US2naWvPmWE="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/kwrited-6.4.3.tar.xz",
+    "hash": "sha256-/hRLXtQnDL1F9xGHuXDkxOPgA1wa/EBxmxyGK4rbCYs="
   },
   "layer-shell-qt": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/layer-shell-qt-6.4.2.tar.xz",
-    "hash": "sha256-e+rQL1BufB763GFYjMUujtL6Rnyhg0hcO3KAwIpaYxI="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/layer-shell-qt-6.4.3.tar.xz",
+    "hash": "sha256-M+ZOwM0tnpVHw8P6qcTWogBr9oH6w2FRH0QbUfnd23w="
   },
   "libkscreen": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/libkscreen-6.4.2.tar.xz",
-    "hash": "sha256-c9+69sQ3pcHQH3aLTxQAcNBH+P7DBkQqzZOrVIN+wao="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/libkscreen-6.4.3.tar.xz",
+    "hash": "sha256-ol8GBBEGUshH4ADt5v3p8nfrOIUO3qvePjpB0uuBsGs="
   },
   "libksysguard": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/libksysguard-6.4.2.tar.xz",
-    "hash": "sha256-5XHYTNsLpcPePCabNKJ2aylMUjNwuiy3jW9OUqO7R9k="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/libksysguard-6.4.3.tar.xz",
+    "hash": "sha256-V6NTMV/SCw5GbuOZ2Oxq+ee1dDKDEfqHF3MSZ763MuI="
   },
   "libplasma": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/libplasma-6.4.2.tar.xz",
-    "hash": "sha256-qbtVMubvswgzx2teLg+xzhquVAvraBO2kWPSC5bVYKw="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/libplasma-6.4.3.tar.xz",
+    "hash": "sha256-9QjOztMqEURi5eMRlWAO5EChohuOt3uiADPPuJK7DMg="
   },
   "milou": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/milou-6.4.2.tar.xz",
-    "hash": "sha256-smV6I1WaG/+FqzC2svXS4anBSZ7Qrwla2oOthby1paY="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/milou-6.4.3.tar.xz",
+    "hash": "sha256-1nnJW2KuuBSb02ivHYMf7nnrqqw+5HnaZ8RQ6A/TX/E="
   },
   "ocean-sound-theme": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/ocean-sound-theme-6.4.2.tar.xz",
-    "hash": "sha256-0bRaGlY/iK6lHMH2PjpREghMvNHwOEOU64qNkcXIpGY="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/ocean-sound-theme-6.4.3.tar.xz",
+    "hash": "sha256-s/ggACbvS+YCN5XbPZr/Lk+GrHXVH8AjPqJpumVChDI="
   },
   "oxygen": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/oxygen-6.4.2.tar.xz",
-    "hash": "sha256-i70B4P5cAKMcyT+3u588rfgOn+iwzkQtupJOEQL2f/o="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/oxygen-6.4.3.tar.xz",
+    "hash": "sha256-f+VdNdt+GsAZushbVdUCbc+ZwfS78Y5a7zinW8Adz2g="
   },
   "oxygen-sounds": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/oxygen-sounds-6.4.2.tar.xz",
-    "hash": "sha256-EFCF+0JnJxQoDq9gzLL5/eVOj+81aGdKvnCwiXKPT30="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/oxygen-sounds-6.4.3.tar.xz",
+    "hash": "sha256-RAVm+ahMnOkOBLVhq5eQmDi1Gcg/fe61dNBckzuvLis="
   },
   "plasma-activities": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-activities-6.4.2.tar.xz",
-    "hash": "sha256-u8oDrGpqcZWLRCbVdexoI5klzT7Ry6W9Fxt+e4YFqNs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-activities-6.4.3.tar.xz",
+    "hash": "sha256-HI3KdGYC3vrNSVua5jfBcA075+fjzF1Jml/WaaC5jvA="
   },
   "plasma-activities-stats": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-activities-stats-6.4.2.tar.xz",
-    "hash": "sha256-xon1HSnwtlqRPm10ZIQ0fVFt+aFy8sUee8hcrecqjno="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-activities-stats-6.4.3.tar.xz",
+    "hash": "sha256-mRAC49qbWWm5WDzRaQUKI6rL4C8tfUqxoZ9b18crO2s="
   },
   "plasma-browser-integration": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-browser-integration-6.4.2.tar.xz",
-    "hash": "sha256-y4W5WagRCb8qqC91gpsOGDPJtMBriBnDBPfKXjIPFUs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-browser-integration-6.4.3.tar.xz",
+    "hash": "sha256-WMznF6tOw66UGL4F6GfCyD0jKG0dxo8mUM6hizF5q8s="
   },
   "plasma-desktop": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-desktop-6.4.2.tar.xz",
-    "hash": "sha256-MpaRuS82jCIRRgRlDjnbkcY4cMgMDAjoU8agQNvTCoQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-desktop-6.4.3.tar.xz",
+    "hash": "sha256-GQo/VY9rP6khZMPyaecP/R6YHjUt1xikOkywByRapSU="
   },
   "plasma-dialer": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-dialer-6.4.2.tar.xz",
-    "hash": "sha256-l9UkW9yylvJCXNJ3NK/EYWpi6VYKwqEnv+WVxbfFJXs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-dialer-6.4.3.tar.xz",
+    "hash": "sha256-p960P1UuPAecHl3RT+xfbrcuVQJPI6Kbe8LQE9PCM+o="
   },
   "plasma-disks": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-disks-6.4.2.tar.xz",
-    "hash": "sha256-cZvMFQpGJSsO8WT5CVELOMYusNsRrxYVbB0CbzNGWtk="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-disks-6.4.3.tar.xz",
+    "hash": "sha256-vW5jR1ZCr+ciKGLXLUVM2cpsfzkfSBwrFFwqt5NGwhM="
   },
   "plasma-firewall": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-firewall-6.4.2.tar.xz",
-    "hash": "sha256-cRXcGHF16e2KIvbbh2ZiE9jlyV2mbErjdxorvxy4VJs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-firewall-6.4.3.tar.xz",
+    "hash": "sha256-vHgAR7ZWarEjgnWwLBIOKnRUIiy0XEf8spYAMIaDxow="
   },
   "plasma-integration": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-integration-6.4.2.tar.xz",
-    "hash": "sha256-8LVs4ErhEXzA8ipypgAWT9IUiiW3553AxMUH+ImQpcw="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-integration-6.4.3.tar.xz",
+    "hash": "sha256-cfPmQ9e38z/C5HOFBCTc+wDDJY1/4uJxoDJiEzMoi9c="
   },
   "plasma-mobile": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-mobile-6.4.2.tar.xz",
-    "hash": "sha256-p5O7SWV+40IhLQuCCOz+6uyArVzZZA2fBBQi6fkcn2A="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-mobile-6.4.3.tar.xz",
+    "hash": "sha256-4089dZ3kh+QOWQAQ69Fsx0CBHNFd4AEfp3xBcq+WHfM="
   },
   "plasma-nano": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-nano-6.4.2.tar.xz",
-    "hash": "sha256-HqL2PEcuL+2bwgun0Om7MIDBToMCn/htFwaIopjwqCM="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-nano-6.4.3.tar.xz",
+    "hash": "sha256-CnxbV63/Wu93yJHoiDqwLFQ6/IYKueK1745VBnZTilY="
   },
   "plasma-nm": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-nm-6.4.2.tar.xz",
-    "hash": "sha256-eG+s60HArZEuBcVHgO2TMcQBlwf7EdzZBPGBOi/Wh2k="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-nm-6.4.3.tar.xz",
+    "hash": "sha256-Z8OOPApU6QrhI3mRFCuSBkY9Q8Lq2O313Vu3oWpGoT4="
   },
   "plasma-pa": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-pa-6.4.2.tar.xz",
-    "hash": "sha256-V9cdQErXnobcEB4o5+g7j0xtvYJb4dsi8pr4Gi2izUU="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-pa-6.4.3.tar.xz",
+    "hash": "sha256-aw49OrRpz4b8GNIR/L9BJRqjOjAUoyt37EGQX9L6TiE="
   },
   "plasma-sdk": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-sdk-6.4.2.tar.xz",
-    "hash": "sha256-5/DiYmnWxPI5LYWhtoWY7dH9TAcRZbeiWklv2+WgOeE="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-sdk-6.4.3.tar.xz",
+    "hash": "sha256-m3zjZFmz8s2Ru+CUGto+uzjv8BSZOcWdqy0LDTkowGQ="
   },
   "plasma-systemmonitor": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-systemmonitor-6.4.2.tar.xz",
-    "hash": "sha256-pIZhYNvcVvp7hfSOYyZDuC1tNmdMdU+Zafzq3W8+pTg="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-systemmonitor-6.4.3.tar.xz",
+    "hash": "sha256-aFbjmSZVJjMu6TifvPgZ09B6DqLtRWfVRa4IjkiV0jA="
   },
   "plasma-thunderbolt": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-thunderbolt-6.4.2.tar.xz",
-    "hash": "sha256-cNjE7N+ibccva7ZEctbcVRPKlPCCPYJpT/7sntWrOhY="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-thunderbolt-6.4.3.tar.xz",
+    "hash": "sha256-aYn51hqotPoh2iPeALIxZO0VN1mG0nFgGRqQtawTP1I="
   },
   "plasma-vault": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-vault-6.4.2.tar.xz",
-    "hash": "sha256-vSk0YVkv57EkPPpFyH9bGRlrMN1/ADvlTzi2pIG/UZY="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-vault-6.4.3.tar.xz",
+    "hash": "sha256-uXkOHGYGUFBDzQxfWJYP5d4dGgT1OazjuYbZbUcDTsc="
   },
   "plasma-welcome": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-welcome-6.4.2.tar.xz",
-    "hash": "sha256-bVfIrkRYph+2BXSwF1sup2bQ8oIhQiGU7xA8D7fsfIQ="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-welcome-6.4.3.tar.xz",
+    "hash": "sha256-1xzWOZ91n6T8+jD1CKRgqzfSq0+9zd+aLn8rWrhwtGM="
   },
   "plasma-workspace": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-workspace-6.4.2.tar.xz",
-    "hash": "sha256-7WV7457JvB1OW6TF5xe0q2g90nvs7Prvbn4gn3cbSFA="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-workspace-6.4.3.tar.xz",
+    "hash": "sha256-clTyhakeyAKwYSp62yQtmDYqzN/4ZvwShbtluASN7bg="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma-workspace-wallpapers-6.4.2.tar.xz",
-    "hash": "sha256-06iVlvN2HWJ2wMvCaPerjrcjhhgvjTVovpvDy3bBm38="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma-workspace-wallpapers-6.4.3.tar.xz",
+    "hash": "sha256-9dIdq7VO20SDtXihp+foLw5x/K2XS+8kQSE01NQ6ycQ="
   },
   "plasma5support": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plasma5support-6.4.2.tar.xz",
-    "hash": "sha256-JKB87/CDpqei2bQVKBJUkFBiPENO9zGRCZYwhaEUrvI="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plasma5support-6.4.3.tar.xz",
+    "hash": "sha256-Homok10Y2YqPy+Av80d0iThbtCqATlQ7uyTwQ/XNjPY="
   },
   "plymouth-kcm": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/plymouth-kcm-6.4.2.tar.xz",
-    "hash": "sha256-3GQyiAKa9btFixXYPW0M/VwAzqajRUj+g6UsM9wrOpI="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/plymouth-kcm-6.4.3.tar.xz",
+    "hash": "sha256-ONxaWan+fXX6gAr6V604RF89n608obsGbm5GSDj6fg8="
   },
   "polkit-kde-agent-1": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/polkit-kde-agent-1-6.4.2.tar.xz",
-    "hash": "sha256-Kq+ua00EgBjDmPSaFf+YchmDGu4i/sVNCPIHhjQXD5o="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/polkit-kde-agent-1-6.4.3.tar.xz",
+    "hash": "sha256-InMbD6Aun9y9WSajxThhAPIKzXoCY5ZyFlebCERWguc="
   },
   "powerdevil": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/powerdevil-6.4.2.tar.xz",
-    "hash": "sha256-y/ifJe/Iy4fEfFLrV1eBsjajU3lvcxcqQ7iNRBZixsU="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/powerdevil-6.4.3.tar.xz",
+    "hash": "sha256-wkfQxBSQXeCfHAEzAoSB+w8ez6JtiTcqzvr/qxUFK9Y="
   },
   "print-manager": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/print-manager-6.4.2.tar.xz",
-    "hash": "sha256-brk+AAZa3hcTf/a0ruxIhltRSbz8Jff5xZPfTRoWaL0="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/print-manager-6.4.3.tar.xz",
+    "hash": "sha256-/f1/42htk351wopMuQG5P0+iiWd+8uypSlDYNVOjLTQ="
   },
   "qqc2-breeze-style": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/qqc2-breeze-style-6.4.2.tar.xz",
-    "hash": "sha256-NuBbGyJ7W2WbiwuIbcNN/sIbCZJb707D5x7ygyXG7Ik="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/qqc2-breeze-style-6.4.3.tar.xz",
+    "hash": "sha256-PGytdAsDEzpwheQ30MsWrOq94oDFXAIrAnLvRNPTI6A="
   },
   "sddm-kcm": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/sddm-kcm-6.4.2.tar.xz",
-    "hash": "sha256-988F3cfix2M72eKaX92vpuCGB9ayA0dpqPSXTIuoR88="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/sddm-kcm-6.4.3.tar.xz",
+    "hash": "sha256-UxQSOsVTiPcBViFjm42DZ8yCns7yU1aIkpjWvlSPjPY="
   },
   "spacebar": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/spacebar-6.4.2.tar.xz",
-    "hash": "sha256-l9lAg3wc5aPXRM/q2jOTXblqjHrP+ALt0y+7r9Eei2E="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/spacebar-6.4.3.tar.xz",
+    "hash": "sha256-9Rwm4KtPadbXJ2iPVh2AdeAOLSlYGosKnDoED/4JynE="
   },
   "spectacle": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/spectacle-6.4.2.tar.xz",
-    "hash": "sha256-GLHQt+JmgGZuuGorCQjDbZ4XpJizUpRNibkBGDkg4Ms="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/spectacle-6.4.3.tar.xz",
+    "hash": "sha256-mYb8CR+ROj8OFSC9izoz6cF04D9ItLKvMZK9ijG7Kdg="
   },
   "systemsettings": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/systemsettings-6.4.2.tar.xz",
-    "hash": "sha256-vFZoCu1tpn3qAmoLxgV0w/Olz6s5kxMZI7aY0oEC1gs="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/systemsettings-6.4.3.tar.xz",
+    "hash": "sha256-zBzc1xDz9f0kJIbtypTXGT1F20F4A+1imsdifrIwVVY="
   },
   "wacomtablet": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/wacomtablet-6.4.2.tar.xz",
-    "hash": "sha256-R+aPq/fLHjyXAqxhsaYJvPn4PEgJxD0Et23ln2ih9Nc="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/wacomtablet-6.4.3.tar.xz",
+    "hash": "sha256-NT1D9an3qwRcHwGKvVSt3GOPsJTuxTdfH/YxaRkDM5g="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.4.2",
-    "url": "mirror://kde/stable/plasma/6.4.2/xdg-desktop-portal-kde-6.4.2.tar.xz",
-    "hash": "sha256-K2dIB9KnhJN6C87wJxOVrYWjVHUlO6nxirotdtgzClM="
+    "version": "6.4.3",
+    "url": "mirror://kde/stable/plasma/6.4.3/xdg-desktop-portal-kde-6.4.3.tar.xz",
+    "hash": "sha256-P+xx4AWr6Ds9WTp0vDMEwXjWBYg/47d/kVxkz0XB/Cc="
   }
 }
\ No newline at end of file
