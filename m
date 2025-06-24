From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages: Plasma 6.4.0 -> 6.4.1
Date: Tue, 24 Jun 2025 12:44:21 +0000
Message-ID: <419554.patch.ac9539cd82b4@nixpkgs.nixlore.dev>
In-Reply-To: <419554@nixpkgs.nixlore.dev>
References: <419554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419554/commits/ac9539cd82b477082f13dcc79943774f7b07ad2c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 414 ++++++++++++-------------
 1 file changed, 207 insertions(+), 207 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index a8efae02fd77..c41e5437e303 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,347 +1,347 @@
 {
   "aurorae": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/aurorae-6.4.0.tar.xz",
-    "hash": "sha256-VjxChfQmhIJW6SyISgWKVy1Z31q5pMi5BzhSJuxKwLI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/aurorae-6.4.1.tar.xz",
+    "hash": "sha256-4hZ73nLjVc0AZXOeqNLNnR3z9D6beAn8VwKzs1K7/WU="
   },
   "bluedevil": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/bluedevil-6.4.0.tar.xz",
-    "hash": "sha256-8yb1EFCmDqwRNlKeFojg3ZAL1brP3cDn3ZQbLXV2rrk="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/bluedevil-6.4.1.tar.xz",
+    "hash": "sha256-mtR03dabzoVJgNMEL96JBb2UBZ/aqoAEJcds12J+Bu8="
   },
   "breeze": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/breeze-6.4.0.tar.xz",
-    "hash": "sha256-z9s48KTixCjpylpf0SQAtoBKvN1TWbY2+lMno1Eh6GY="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/breeze-6.4.1.tar.xz",
+    "hash": "sha256-T+AIX/ohsuOu9J3E5chi8i7xM5WpaBOHqZAwh0PwHFU="
   },
   "breeze-grub": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/breeze-grub-6.4.0.tar.xz",
-    "hash": "sha256-syzAxAqtGM7tbowlxlTc/ELUbd2Zm8oFBKCSlZhvYwI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/breeze-grub-6.4.1.tar.xz",
+    "hash": "sha256-c6yyJ5vbMtXpeqeHha4P6vBuQnQTtNvR3LZbu9zacwM="
   },
   "breeze-gtk": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/breeze-gtk-6.4.0.tar.xz",
-    "hash": "sha256-WFJjJxTE17d1SBUe9efe2t7TMfbpARGxbdcQ4Bu6j60="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/breeze-gtk-6.4.1.tar.xz",
+    "hash": "sha256-4Qj+nLx2oPUf2N+cYw05l4o8H7bPrznZqy9VVJRie1g="
   },
   "breeze-plymouth": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/breeze-plymouth-6.4.0.tar.xz",
-    "hash": "sha256-S1DBCbItJbH7YT/K5Qq+NbEAuQgyaudqPdgydMoPTPI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/breeze-plymouth-6.4.1.tar.xz",
+    "hash": "sha256-JSE/12TBsME2nbqFASXjsC2ZkKuQwcZ0PKodCHy3BkU="
   },
   "discover": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/discover-6.4.0.tar.xz",
-    "hash": "sha256-CfsdY6puw61W5gb0i24Q1Z7rN9m1J+VKIRtKedblIkI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/discover-6.4.1.tar.xz",
+    "hash": "sha256-80zqQ4qKCuC7b9E+QWTUnHoqmFfiBDAMzCdvLV+JgjA="
   },
   "drkonqi": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/drkonqi-6.4.0.tar.xz",
-    "hash": "sha256-BGqJ475WIGBu2tlF6/L1KHWlytZ0A8Ha86G/5ShoPqI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/drkonqi-6.4.1.tar.xz",
+    "hash": "sha256-REnekqvM46h7RyeWQffxcmqo0C5vMVSPDzJ3ks6C/UM="
   },
   "flatpak-kcm": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/flatpak-kcm-6.4.0.tar.xz",
-    "hash": "sha256-KCw6dSf4sdsTLaB992jXLFK7yj4n8iFvS6ahcx3QTeI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/flatpak-kcm-6.4.1.tar.xz",
+    "hash": "sha256-27UINtKXUF5efF/LKeIrb/IbUtBE7gf4QriZlMXapd4="
   },
   "kactivitymanagerd": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kactivitymanagerd-6.4.0.tar.xz",
-    "hash": "sha256-zVaf4lsNZwHDMOCPw+3lfVf/guluxtNH51dbsy+qurs="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kactivitymanagerd-6.4.1.tar.xz",
+    "hash": "sha256-tt1cG4TT0ucNt58W7O/iOsr1PEX9XCursu6ZS0ZsrJk="
   },
   "kde-cli-tools": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kde-cli-tools-6.4.0.tar.xz",
-    "hash": "sha256-T06+18F6JQecVO8DGSmsVdZ3es089ZXKY0P00KTwC6k="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kde-cli-tools-6.4.1.tar.xz",
+    "hash": "sha256-LZCrDANPudKBZ1Dams45twi3EtP3NBZj67v+iNWwLKQ="
   },
   "kde-gtk-config": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kde-gtk-config-6.4.0.tar.xz",
-    "hash": "sha256-ygZtqEJyKAw/1qGBlw2U854Re+yM7pHXGi4lLCFF788="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kde-gtk-config-6.4.1.tar.xz",
+    "hash": "sha256-S79X5NeYqJnD8SM1BClZrvz11q81SwSJXk6N3ujIxD4="
   },
   "kdecoration": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kdecoration-6.4.0.tar.xz",
-    "hash": "sha256-pMyMS8dB0KQj11DO1m4UG5uY/McUaKshDlTaOCFTtYA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kdecoration-6.4.1.tar.xz",
+    "hash": "sha256-obRAHtr3/iFjw+HKtUjZPDExlXuFNPISSe787uSW4SI="
   },
   "kdeplasma-addons": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kdeplasma-addons-6.4.0.tar.xz",
-    "hash": "sha256-XwS3FmjLhADglL7Oa7bHRra7k2W8EWk4tm2Kq9hJNVo="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kdeplasma-addons-6.4.1.tar.xz",
+    "hash": "sha256-iUv51ID9vwo+AFczkVNaQemlfO5yP7rQ+NosFtKZ0vY="
   },
   "kgamma": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kgamma-6.4.0.tar.xz",
-    "hash": "sha256-IRQh+vjZAB3JNgkv0fTyEVNIWvQ08AcfVdIovRo5xUg="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kgamma-6.4.1.tar.xz",
+    "hash": "sha256-zClBxUYyHA9ACHqB4sPY1E6jhFA0wWQXmmOEtU7w+5A="
   },
   "kglobalacceld": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kglobalacceld-6.4.0.tar.xz",
-    "hash": "sha256-9+Z6c2e2C9RTBVjvkZgN+ha7UA1VFutonrUAQeELDzI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kglobalacceld-6.4.1.tar.xz",
+    "hash": "sha256-PuOK9MlVHeZAoYZ9J4NS2BcUaSz3AAwg0Z3CYuBL9DM="
   },
   "kinfocenter": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kinfocenter-6.4.0.tar.xz",
-    "hash": "sha256-TS3q9MH/dv8QDtawfXyxWLoRbEwiG3tfeyVEAoUFRJQ="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kinfocenter-6.4.1.tar.xz",
+    "hash": "sha256-IOr7rnikN/dnuLbpSTh1sjADP5dgRUcy6BBIPIISeSc="
   },
   "kmenuedit": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kmenuedit-6.4.0.tar.xz",
-    "hash": "sha256-SuSmetygfhDCR1uaGay9KD0YQKmWu8CE2bGyN8fm74g="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kmenuedit-6.4.1.tar.xz",
+    "hash": "sha256-VdsXXw897aYVS/sMchrfGD9jwTS3eFjJ+74IWK6cd3M="
   },
   "kpipewire": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kpipewire-6.4.0.tar.xz",
-    "hash": "sha256-1ZdmWk7lekmT2QjmIVEkKumlo6JedtC6AD85ymhp41o="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kpipewire-6.4.1.tar.xz",
+    "hash": "sha256-Npbf0ZtT5e+h57xpDDggkZuLvcDXj5Z3nMOzGekDX+I="
   },
   "krdp": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/krdp-6.4.0.tar.xz",
-    "hash": "sha256-78FnobeNIWoopi/TzJmBhQKGK6hB7/F1k+4VchzhRdU="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/krdp-6.4.1.tar.xz",
+    "hash": "sha256-zoGR8xXF9HBGuZh/Uv/wqI/8P51AmJ7yQj8QuY4sWMI="
   },
   "kscreen": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kscreen-6.4.0.tar.xz",
-    "hash": "sha256-5M7giQpTQFMVH6XoU3Ktgukmm5TNPcMytzfDbEcRcn8="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kscreen-6.4.1.tar.xz",
+    "hash": "sha256-w6KFacTwkt74RWTpFi64p/poGo9GWKFNgkNuohdU3Fs="
   },
   "kscreenlocker": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kscreenlocker-6.4.0.tar.xz",
-    "hash": "sha256-uEAgK6a1vXgyqyEWvu4sjjhvqbhE5tsOQlqEAGtmmPo="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kscreenlocker-6.4.1.tar.xz",
+    "hash": "sha256-yEnck5oFCibycDk/i1nouG1nGYOnUuAUr3yJoclVuSU="
   },
   "ksshaskpass": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/ksshaskpass-6.4.0.tar.xz",
-    "hash": "sha256-zjx7qfFmOOteA3iCFEioS5oGGSKL6BluVcOV/U10OAY="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/ksshaskpass-6.4.1.tar.xz",
+    "hash": "sha256-VJXbLUX5sqxQqBOC9+OMmauD1+o0rc9ysFwmDZ2KNDM="
   },
   "ksystemstats": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/ksystemstats-6.4.0.tar.xz",
-    "hash": "sha256-4PiFWk25FQgGa52lEI3bzki7rdpku5ZlOsL7MS/BRo4="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/ksystemstats-6.4.1.tar.xz",
+    "hash": "sha256-pwp0070kEW9gAQhrlCzJ1p91FPP1t8KgOC1dwoHn8Ko="
   },
   "kwallet-pam": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwallet-pam-6.4.0.tar.xz",
-    "hash": "sha256-RQ5Na4BMWX61EVkADhk2iJJuTYIlrhmhYn4l0R/ri14="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwallet-pam-6.4.1.tar.xz",
+    "hash": "sha256-BNTXB1y5PKwQp+BQSDbZYcei7aTwiYe7UA+ScgApi3w="
   },
   "kwayland": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwayland-6.4.0.tar.xz",
-    "hash": "sha256-CmSafVAjcCLJsMDz798qe/vreU43zzdcohkOZLXR2x8="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwayland-6.4.1.tar.xz",
+    "hash": "sha256-f48oQSL/2kTF4dZEJ76QWcoj9an78JLiod5tQd5FhiU="
   },
   "kwayland-integration": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwayland-integration-6.4.0.tar.xz",
-    "hash": "sha256-olIYm9HKCRWbtweBb/nVUqWzAJMpyTCg6YN3KEvw8Rw="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwayland-integration-6.4.1.tar.xz",
+    "hash": "sha256-IQk2AksNGsr5zZOo94SjSBBhno6zVvaPAgVHU1QK5gs="
   },
   "kwin": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwin-6.4.0.tar.xz",
-    "hash": "sha256-DTSSMXpxmmRb8ok/ysIbspeWBrrzcDYQ5Va1961U3mo="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwin-6.4.1.tar.xz",
+    "hash": "sha256-1OQwbJbMLouoYw6sMjT7wIVoWwCrxeWvwsLBxsb8pNQ="
   },
   "kwin-x11": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwin-x11-6.4.0.tar.xz",
-    "hash": "sha256-dtfAGOtu5lcpLIkquc50CYKQ7uB8P9+p18UxSX2OW3c="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwin-x11-6.4.1.tar.xz",
+    "hash": "sha256-eYy9ba9fstfr20lOaxLzmp7A4CWicjNiEhOWYUEgfAs="
   },
   "kwrited": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/kwrited-6.4.0.tar.xz",
-    "hash": "sha256-ZCxWdKsNlcoKQtbRstrKtf+/wGcZgZUo+iUVPGimRUo="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/kwrited-6.4.1.tar.xz",
+    "hash": "sha256-qApe1F7WM/Fc86QrLZVmCNnmpaePJn3zOslqr8wg2NQ="
   },
   "layer-shell-qt": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/layer-shell-qt-6.4.0.tar.xz",
-    "hash": "sha256-K55BM9Cb6Fji7mEHpWir0xoWC0ZlRatLZjEcaDlcd7A="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/layer-shell-qt-6.4.1.tar.xz",
+    "hash": "sha256-54HK3sALTDibkUPLOkDfd4iqTU0hHIhH9rm2UXbm6c4="
   },
   "libkscreen": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/libkscreen-6.4.0.tar.xz",
-    "hash": "sha256-4kBHbhXFfoWnkQf++9zLBwgoiaSUtXqlx8Tm8gjpEho="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/libkscreen-6.4.1.tar.xz",
+    "hash": "sha256-dBU8GUDd7sCZuhIMenm7yzn/42NE581cQ2CHdq9bLRQ="
   },
   "libksysguard": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/libksysguard-6.4.0.tar.xz",
-    "hash": "sha256-v9C695c0B0RAk+E6XOKzEM7lhuO7xdThB4W8Gg1FpmM="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/libksysguard-6.4.1.tar.xz",
+    "hash": "sha256-fDOUnb3MzuzjX779JEpESbI7UHHgytCC+RruZPeygeE="
   },
   "libplasma": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/libplasma-6.4.0.tar.xz",
-    "hash": "sha256-/4bw2QYlS7yfkQfzg7Gfu1un2yQ/q38tfSeP6DFGNUw="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/libplasma-6.4.1.tar.xz",
+    "hash": "sha256-O6Tx+KmWix0zlWT5GzOBjoDmEt5+U0WREXJGlj0scXs="
   },
   "milou": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/milou-6.4.0.tar.xz",
-    "hash": "sha256-7SWKx4tH2O7oFxOIq8EtxzuvP+gkK8EZpqMUMdfbPzA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/milou-6.4.1.tar.xz",
+    "hash": "sha256-IZQ2nUxFpTe3kyK/3T7MUlL7Vd/Y968hA8j3t9ouUIA="
   },
   "ocean-sound-theme": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/ocean-sound-theme-6.4.0.tar.xz",
-    "hash": "sha256-r6ZyqRyuqaNPn+aZA7/02M+ZsWOT21LVRvq+K1uOp3M="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/ocean-sound-theme-6.4.1.tar.xz",
+    "hash": "sha256-o/ddckD0SKRnOT6xTxQxrAsFNf5JKYyf+hdLAFAJl/M="
   },
   "oxygen": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/oxygen-6.4.0.tar.xz",
-    "hash": "sha256-p29NbjoPnvZzq3W3sULfUTbYevHwlMz63Svm5s5sLCQ="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/oxygen-6.4.1.tar.xz",
+    "hash": "sha256-b5siN5HxUR5v7sS2i6YDThJF4D6iHRMf4YxKhJdVRqU="
   },
   "oxygen-sounds": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/oxygen-sounds-6.4.0.tar.xz",
-    "hash": "sha256-Wz1d8nOQ7ggmCWSypo1Zl/L1B9F1MRRg+6Gs6kFNyFI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/oxygen-sounds-6.4.1.tar.xz",
+    "hash": "sha256-pv3YCBYyLq0GRdiJUQpUAh/UvYGEiBTfh1SM8m4HaD8="
   },
   "plasma-activities": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-activities-6.4.0.tar.xz",
-    "hash": "sha256-Go8DS7iVx1d5jFvoeiDbVGlvRe7ePXG4uBXPZmz864w="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-activities-6.4.1.tar.xz",
+    "hash": "sha256-DsBpK13LBfyC0ef3KFq4LaImndt9Axi49KYQONpE2WM="
   },
   "plasma-activities-stats": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-activities-stats-6.4.0.tar.xz",
-    "hash": "sha256-kxNliQbYG/KW2emKwZeQuD6Ii6ifESPGKwpy+TjyjuY="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-activities-stats-6.4.1.tar.xz",
+    "hash": "sha256-rfX0v6dY/0EwmXjvULv1/wpZbq+RNzhtS4cOe8wjMLc="
   },
   "plasma-browser-integration": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-browser-integration-6.4.0.tar.xz",
-    "hash": "sha256-FH4LixBeR8o/xpTdLYbsvqp8PDFdi/PaDUtuNagp56Q="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-browser-integration-6.4.1.tar.xz",
+    "hash": "sha256-eqDYwMci6fdjuu9cFTp/iC9JDbz5lWPQRye3WcXC1jQ="
   },
   "plasma-desktop": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-desktop-6.4.0.tar.xz",
-    "hash": "sha256-GOEUAzwYLSY8k39bxBeTJSkx3NrCKwTUnTOgEJuyrrI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-desktop-6.4.1.tar.xz",
+    "hash": "sha256-tc979WDIpK/1oSGc+kF6h2uYIHGju4AdKv9T2/GKBYQ="
   },
   "plasma-dialer": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-dialer-6.4.0.tar.xz",
-    "hash": "sha256-pyPbCGLDWhw48Fn8zs8rUECrOiv/+gHPY7fh+yUh45A="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-dialer-6.4.1.tar.xz",
+    "hash": "sha256-8bIXU1QRiWxHwQ4cc99Zsp9mQwU8cdfuHWXqLiUr0Q4="
   },
   "plasma-disks": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-disks-6.4.0.tar.xz",
-    "hash": "sha256-lMle0b1JREjIHjU2Dci0muBazsExZR7IFxb0pSIY6pA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-disks-6.4.1.tar.xz",
+    "hash": "sha256-yY+aDVMimCqQhJfXzAKGeCVIYle44lRi0ZfzNgEcUxQ="
   },
   "plasma-firewall": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-firewall-6.4.0.tar.xz",
-    "hash": "sha256-8MCE2Yxff3Kjc1X9vN/nwv8CBe0kAJAUQGqSRNZIRoU="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-firewall-6.4.1.tar.xz",
+    "hash": "sha256-ctXVNJPuOQGEf+Y8+XamjX9gGwh40spnBOhkoFwPv5w="
   },
   "plasma-integration": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-integration-6.4.0.tar.xz",
-    "hash": "sha256-pxhoIFKN72+Ie2Qu+nv7TE4UjRTmXvCreH/DWmLigdA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-integration-6.4.1.tar.xz",
+    "hash": "sha256-EoE9sNZoVVBXAammIi5qUTpVV4kDJfEMofy/eH2R7eM="
   },
   "plasma-mobile": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-mobile-6.4.0.tar.xz",
-    "hash": "sha256-1m4fkOvV+ZPueDW3+K6suq0VtB5W3wqyq65Ve0Ck2Dg="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-mobile-6.4.1.tar.xz",
+    "hash": "sha256-+1ivtVRjh7bYN7rGEyNXTgywKBvKob3gH0KKzsWZ8xY="
   },
   "plasma-nano": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-nano-6.4.0.tar.xz",
-    "hash": "sha256-gF400TsjLpf5D3pU/DnLx5qU2ZZ83e3t4GAgKD4+n/E="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-nano-6.4.1.tar.xz",
+    "hash": "sha256-dg9AAdpOMJqWH27gpbl+df+cyzLwQgcLNAz/cHhbMRM="
   },
   "plasma-nm": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-nm-6.4.0.tar.xz",
-    "hash": "sha256-JZC7gTpX7UEdNwfrrUuo4tvE7V2DC/I1R/loYpcV1Tc="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-nm-6.4.1.tar.xz",
+    "hash": "sha256-UdwzjlHWBuEx9OM9T7e7KOrYpJzWikYiUtySClkRHFA="
   },
   "plasma-pa": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-pa-6.4.0.tar.xz",
-    "hash": "sha256-exm0FHhwiDWhWASU5VIYA7ybeUdLUO0ev5MYog4e0ag="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-pa-6.4.1.tar.xz",
+    "hash": "sha256-C3lyY/Ug3n1zgbcFsW1e/Ul2ZMTzdhoty6k8axxKttE="
   },
   "plasma-sdk": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-sdk-6.4.0.tar.xz",
-    "hash": "sha256-s/ExaxY7tearhpcDBuZjdgrpOBSkPtQ/Ky92ESisKIU="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-sdk-6.4.1.tar.xz",
+    "hash": "sha256-c6hlAmveq0XI9ItQrGVvDmJrsEE+dkfAFtkGi8sPVEY="
   },
   "plasma-systemmonitor": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-systemmonitor-6.4.0.tar.xz",
-    "hash": "sha256-lDac1svv9f+vNgXudmDqSqoD2VkoKw8g1lmpU64tl1o="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-systemmonitor-6.4.1.tar.xz",
+    "hash": "sha256-sYENMpuBrDWvynX1/yiHtyTi/HsfnFEBmLh8KcuL3l8="
   },
   "plasma-thunderbolt": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-thunderbolt-6.4.0.tar.xz",
-    "hash": "sha256-w92KudTZFGkp87OWftV/ZpXQpW+Q8oGWTRzwTa9uXI4="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-thunderbolt-6.4.1.tar.xz",
+    "hash": "sha256-FSxKrKBrV5HBGyBdehA+gGHcX/qt/3T0/Q8Zhc/Jzj0="
   },
   "plasma-vault": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-vault-6.4.0.tar.xz",
-    "hash": "sha256-zdDtq+GiFchWaMRzSfOsju2VpGG71WTWfsjfIXDq52w="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-vault-6.4.1.tar.xz",
+    "hash": "sha256-ayOumkp28MaGltQ0awdjtD5STWBceFcNsy/RC4Znp2w="
   },
   "plasma-welcome": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-welcome-6.4.0.tar.xz",
-    "hash": "sha256-Lw08NImQOoZYa4Otb7UrwVLhtFnkq+yC/wIrUbjStDY="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-welcome-6.4.1.tar.xz",
+    "hash": "sha256-BpW/epqDX01kBq2bdjycyWwH14GVlMT1CIfrcnfnToA="
   },
   "plasma-workspace": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-workspace-6.4.0.tar.xz",
-    "hash": "sha256-lh71T3/SHyEvjWMzAPG7BSBSSql5TkM64avhasBWCys="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-workspace-6.4.1.tar.xz",
+    "hash": "sha256-IGe1OeV0Rbs1/DtYmk9feu4xVJkG4iDojYeQ168yruQ="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma-workspace-wallpapers-6.4.0.tar.xz",
-    "hash": "sha256-zEs1PLI63zJos4sVxvb70lpjd0tJgkaPgORQ9gDTkwI="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma-workspace-wallpapers-6.4.1.tar.xz",
+    "hash": "sha256-ckXn4lj1YoL+IUJZ+ughSV78ArO5GqnWo58r7Z9eYdc="
   },
   "plasma5support": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plasma5support-6.4.0.tar.xz",
-    "hash": "sha256-OuNktBqGjQ/ZlHxTs9iHI5OLsIA/H4Yphfkztslz6EM="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plasma5support-6.4.1.tar.xz",
+    "hash": "sha256-EXo7m806Y96DcZ2U85o0zM9kOnFDXISlxQWwRERrjas="
   },
   "plymouth-kcm": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/plymouth-kcm-6.4.0.tar.xz",
-    "hash": "sha256-WW0OK4QQbLkS1Poo38mmLPppMAEPJ7aPw0ph2TQSWVM="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/plymouth-kcm-6.4.1.tar.xz",
+    "hash": "sha256-KL2d+x5qiAoCsJ3ylJLBbF+7KAU6oqe3wTao4+cGxF0="
   },
   "polkit-kde-agent-1": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/polkit-kde-agent-1-6.4.0.tar.xz",
-    "hash": "sha256-qKtd9qseoF5j7wjrvlNuE5PU9tbdSylzBWGfweh1FcU="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/polkit-kde-agent-1-6.4.1.tar.xz",
+    "hash": "sha256-uxzAN3JTaDNEOdE9x94SxfUXs5g4XxyfUpVxpTkqkwI="
   },
   "powerdevil": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/powerdevil-6.4.0.tar.xz",
-    "hash": "sha256-0K1Uy21MzznA1bfwx98vUbyZ/9P9bKdTjtP0HfxPZ34="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/powerdevil-6.4.1.tar.xz",
+    "hash": "sha256-k+Q4HyU/npYHh/61/LhuoafA4peOOzAJrhkqhq5zRi8="
   },
   "print-manager": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/print-manager-6.4.0.tar.xz",
-    "hash": "sha256-KrsouJRLPkxIQTyzG1TgeMn6jR/YwRWmFQcxA52Sy/0="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/print-manager-6.4.1.tar.xz",
+    "hash": "sha256-kJbF8osp9hmb8Kzph2Nh8zZ7efII4FxKWTOdF9S8GfI="
   },
   "qqc2-breeze-style": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/qqc2-breeze-style-6.4.0.tar.xz",
-    "hash": "sha256-S+kIS9VZdE2Awgs4k8K7tE3Bk/2TJPTbjSf2rQl++kw="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/qqc2-breeze-style-6.4.1.tar.xz",
+    "hash": "sha256-YI/1NtUTVx861Kyv1JYOwLWiq/z/MZMhS6wnonR5a+c="
   },
   "sddm-kcm": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/sddm-kcm-6.4.0.tar.xz",
-    "hash": "sha256-N4t+twvSPMm7ZUs2a4X7YVgkdqvECIYRU0vDyJGPa/I="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/sddm-kcm-6.4.1.tar.xz",
+    "hash": "sha256-otENV7QyyCJ83OGTrbuVAAaaKrHY1kYsahgZknXLnsY="
   },
   "spacebar": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/spacebar-6.4.0.tar.xz",
-    "hash": "sha256-LHSJ/AczyJjSTexA0fuOUHFAMcJkFPaCYma9PJnAFYA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/spacebar-6.4.1.tar.xz",
+    "hash": "sha256-X/eec6cvsOSdE+PTQwPTRcqzP6T/IkdQWErePFJE/4k="
   },
   "spectacle": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/spectacle-6.4.0.tar.xz",
-    "hash": "sha256-cxdWeX6+/p9evbYymwz0zdX2wWmq8WpYwpQF/5emprA="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/spectacle-6.4.1.tar.xz",
+    "hash": "sha256-VHuMxlFzCRYQSosTE1BIFOyn/mpavOJUwQs3/6GxPjQ="
   },
   "systemsettings": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/systemsettings-6.4.0.tar.xz",
-    "hash": "sha256-TDhVGapA6Q3LCxoLBw0zE/2e1fszyWPqVFnOXTFpLz8="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/systemsettings-6.4.1.tar.xz",
+    "hash": "sha256-on8xKikqxMXD76GvcecMqDTX7I6PN6cQz4WuLXu+/5U="
   },
   "wacomtablet": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/wacomtablet-6.4.0.tar.xz",
-    "hash": "sha256-c3FmxmiOSOIdTaNp3C83yG/kjx6rv4ndjPJ4WeGiltk="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/wacomtablet-6.4.1.tar.xz",
+    "hash": "sha256-9n38GT270K5Rxt8IWb6HpNXtae4oO64HzpG0JF++4NE="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.4.0",
-    "url": "mirror://kde/stable/plasma/6.4.0/xdg-desktop-portal-kde-6.4.0.tar.xz",
-    "hash": "sha256-ANt7FVEUaw2pEHi/VAyir1bJ0g+fJUaeJYOdCUVams4="
+    "version": "6.4.1",
+    "url": "mirror://kde/stable/plasma/6.4.1/xdg-desktop-portal-kde-6.4.1.tar.xz",
+    "hash": "sha256-HwHWKfaBjkiqas+D9YwH8N3z4b8qHstEgDr2XN4RlYM="
   }
 }
\ No newline at end of file
