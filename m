From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Gear 24.12.2 -> 24.12.3
Date: Fri, 07 Mar 2025 09:24:06 +0000
Message-ID: <387835.patch.fa7baffa4e1c@nixpkgs.nixlore.dev>
In-Reply-To: <387835@nixpkgs.nixlore.dev>
References: <387835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387835/commits/fa7baffa4e1c174c279cadc4688d00beec783bca
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/gear.json | 1530 +++++++++++++-------------
 1 file changed, 765 insertions(+), 765 deletions(-)

diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 41cdd802ebc4..9c35c5bdb36a 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1257 +1,1257 @@
 {
   "accessibility-inspector": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/accessibility-inspector-24.12.2.tar.xz",
-    "hash": "sha256-GjXsAy60E5ny6/GVWKP6y4at2LH+LXFVK9D7koHuE+M="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/accessibility-inspector-24.12.3.tar.xz",
+    "hash": "sha256-a5ELMYtI3dnufMuUDWFm9iQMlmh8gXJwfzoyXFQz9sU="
   },
   "akonadi": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-24.12.2.tar.xz",
-    "hash": "sha256-qr0GRf7nvYaPUg+MEpqheeravRHqbaHs+SbZSG10xpI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-24.12.3.tar.xz",
+    "hash": "sha256-4eTegFDleOZdcbAnnRCuTQkGulpbAjn4jQFFYCsMF8g="
   },
   "akonadi-calendar": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-calendar-24.12.2.tar.xz",
-    "hash": "sha256-WPmeJ4grprBacSw6+bgDWa9SMvdFiMQ6BeQNlt3fQNw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-calendar-24.12.3.tar.xz",
+    "hash": "sha256-KGWPC/hflgGRB8C05ect/xSutrI2xDYkn6vxi5T0nf4="
   },
   "akonadi-calendar-tools": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-calendar-tools-24.12.2.tar.xz",
-    "hash": "sha256-DJOume9dtb8Qv9+h5oQDnkPk8J2qO6JTM7Vdj2C+XZQ="
-  },
-  "akonadiconsole": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadiconsole-24.12.2.tar.xz",
-    "hash": "sha256-9k+Dwe0GydbmYse5+ClKOPRHRMwgGAM9jXhwPnS3xpM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-calendar-tools-24.12.3.tar.xz",
+    "hash": "sha256-5bNLkNakx7bjANkEqoF4Z+6n7L+uXI7saSNo0jBoVwM="
   },
   "akonadi-contacts": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-contacts-24.12.2.tar.xz",
-    "hash": "sha256-Sj2Dp8L+YTlFQOu2iRu/Vkkx40NTydowyr2AKGGIpgI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-contacts-24.12.3.tar.xz",
+    "hash": "sha256-Jy7uT4CxjX02seXXStY8nNNHe0Goq8tNrzEq6cT1vf4="
   },
   "akonadi-import-wizard": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-import-wizard-24.12.2.tar.xz",
-    "hash": "sha256-cyxeBiKF1nw5IFVbuW1Egwm3xIgMikf4JwY47eeWxOY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-import-wizard-24.12.3.tar.xz",
+    "hash": "sha256-7klYrJPDfuKd3r02/2C/EhLMt95iUzhxKN0q2jLy8yw="
   },
   "akonadi-mime": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-mime-24.12.2.tar.xz",
-    "hash": "sha256-O13gvRuu8b7BUdhEDgcWtOQBfEC3/N6RmX+ITVY1tzs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-mime-24.12.3.tar.xz",
+    "hash": "sha256-uN6OrsAxsrnxnRV5fzsQYQaxaAUof6TtYK5m0M7/YqE="
   },
   "akonadi-search": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-search-24.12.2.tar.xz",
-    "hash": "sha256-Tbdq+PPqUcFcRQRMqKn1bMNWYM0y6y+9vtiPSxwZwDg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadi-search-24.12.3.tar.xz",
+    "hash": "sha256-gP8jDvfdN8VKDpVt7VEbdWdPx85R0K34Fsrm46qE0Jo="
+  },
+  "akonadiconsole": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akonadiconsole-24.12.3.tar.xz",
+    "hash": "sha256-/XhTn0pn1R0Mqfi6m8q8smkMIrWA/wQcdMrVWa8uj3U="
   },
   "akregator": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/akregator-24.12.2.tar.xz",
-    "hash": "sha256-U1fCU6IwrtIOMQHMknLTj/pBk6geMHzqUbcKnIa5Dhg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/akregator-24.12.3.tar.xz",
+    "hash": "sha256-GwslvuLk1TjrfhydCg2oxiA29yRWRZ8JChR0T7cer0Q="
   },
   "alligator": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/alligator-24.12.2.tar.xz",
-    "hash": "sha256-V5NDHcsnVTmun2s2CvvsTZGOmGUcrWfHD5tcYESqqOE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/alligator-24.12.3.tar.xz",
+    "hash": "sha256-azaFNhZSdPItyo0H8pjChza8Rrz3h37QFdAc+/fnVYU="
   },
   "analitza": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/analitza-24.12.2.tar.xz",
-    "hash": "sha256-ZgRVNu6vJMrXEZy0vFki6ggcnza2NgKt+MoDp0j0xDg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/analitza-24.12.3.tar.xz",
+    "hash": "sha256-jBajOOsSMiViQHeLhnqkaczGUBEtmmjzU2TCZ5uT2yQ="
   },
   "angelfish": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/angelfish-24.12.2.tar.xz",
-    "hash": "sha256-Jn80ZLWzACXxIv4FWa6WNdFd7ZzmThVqoSPl9gGTOIU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/angelfish-24.12.3.tar.xz",
+    "hash": "sha256-4IKrcrhLfV0ym0+oHoUlAfNGB8biRI44kN6RIBDo7S0="
   },
   "arianna": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/arianna-24.12.2.tar.xz",
-    "hash": "sha256-tKxRt6MN64+aQLScPQspAsCgFxC+2yJRgAbJyDtW6wE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/arianna-24.12.3.tar.xz",
+    "hash": "sha256-SU/z1L+5x7judjRLdCPEzPfaP5rb+KiZrtRuVzpe+CY="
   },
   "ark": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ark-24.12.2.tar.xz",
-    "hash": "sha256-ra16r1lPpV5feaYN0aMFF0rb2LbVgnYa6wi8vUtBPKA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ark-24.12.3.tar.xz",
+    "hash": "sha256-TrHUOHj1UWm/snpl5vDX9gk6adVtkF/f8kkThlP+Sr8="
   },
   "artikulate": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/artikulate-24.12.2.tar.xz",
-    "hash": "sha256-bLkeYpiEIBN4jxL8EksNEiII8GFDI2FwzS54ZjfUO/Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/artikulate-24.12.3.tar.xz",
+    "hash": "sha256-qmMkpOOoXqyoXhZ+ohOXb90i5Ycc9ASC/T/CY5pww5g="
   },
   "audex": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/audex-24.12.2.tar.xz",
-    "hash": "sha256-wae/S0xw5wIWp7PC9/s333dJRH8P2ghCJflW3TXBksM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/audex-24.12.3.tar.xz",
+    "hash": "sha256-Iz/lLt915GF3V0kkLkeMMmqjouSg0wfwqwdcbLKcZWM="
   },
   "audiocd-kio": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/audiocd-kio-24.12.2.tar.xz",
-    "hash": "sha256-hiqy5xsT5ssWZzC7v8WDQCopbTFe0ixo/ignCodC2Vo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/audiocd-kio-24.12.3.tar.xz",
+    "hash": "sha256-9hT2Hr7nKOlKZ6bO1TIL+wHgPF9t3m47vV0lCCXqSXU="
   },
   "audiotube": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/audiotube-24.12.2.tar.xz",
-    "hash": "sha256-zn34ctq0YFzobNOdOfJh1sDilxa3kVHOv5Gc2VnAtG0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/audiotube-24.12.3.tar.xz",
+    "hash": "sha256-Z+sduTnBIFTlvCK8H/+tAeAny0d1Ng7/m4ANb/8qF74="
   },
   "baloo-widgets": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/baloo-widgets-24.12.2.tar.xz",
-    "hash": "sha256-9ojkZpqzCYEjaiOD21eHqYh/csh1Nq+zEF439YjGtbE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/baloo-widgets-24.12.3.tar.xz",
+    "hash": "sha256-nWN1NJB5XHFRLitmIbSHtHJsHPs5Uu7p9z51qTDkz4c="
   },
   "blinken": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/blinken-24.12.2.tar.xz",
-    "hash": "sha256-1OZDtZ018dx8j9CY4P/kZqVmnbEpvF9l/h9mCQl5f6g="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/blinken-24.12.3.tar.xz",
+    "hash": "sha256-eqFmkfkyinH+9DiIyojl799CuvH/aanpd6nQ7tPsRz4="
   },
   "bomber": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/bomber-24.12.2.tar.xz",
-    "hash": "sha256-GnaYctJ/VPul7bkBucLORBlPbjXdiSFCvmB8Q0yWHLY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/bomber-24.12.3.tar.xz",
+    "hash": "sha256-0EqBMaJX2W49k1dXmQbu+XM4fIcZ+C5sWg2yiFrllA4="
   },
   "bovo": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/bovo-24.12.2.tar.xz",
-    "hash": "sha256-ccbws6rnU9p9JUz6XQEXMNDlfKGRobHWRRvpKGwQSNE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/bovo-24.12.3.tar.xz",
+    "hash": "sha256-lbQixwDbU9B5hc5gRK0tCuo4j5Wmoui9xnnSz9WVxLs="
   },
   "calendarsupport": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/calendarsupport-24.12.2.tar.xz",
-    "hash": "sha256-EbnfaHSa2I+ycgJlxARMMaDuIk6L6lSsMqKprENMy2A="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/calendarsupport-24.12.3.tar.xz",
+    "hash": "sha256-0WEj6U/O2XRUqUYESYte3poU+SFDNNMWpM55m39m0Ks="
   },
   "calindori": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/calindori-24.12.2.tar.xz",
-    "hash": "sha256-JP3B5ryk7BS3CKn5lSBnqSHXfn1Ny1X9zHBwuKUNmeo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/calindori-24.12.3.tar.xz",
+    "hash": "sha256-5OR45Ud82An6z+k7WSqLoB91Cevhh7+97rVzQGR7VvY="
   },
   "calligra": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/calligra-24.12.2.tar.xz",
-    "hash": "sha256-XRjWt5vy7eFwyV3xrJB/M37eJCJ8SCIOnlHdNPoSmsM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/calligra-24.12.3.tar.xz",
+    "hash": "sha256-F/QBVg/Ejf1oVZX6TOGHNhkDrRqtaN5LYe4GgFptqnI="
   },
   "cantor": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/cantor-24.12.2.tar.xz",
-    "hash": "sha256-PtMlGPpW5O43Eq/lurpDPrRMrbSq0hKEU3y3c9MjjNM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/cantor-24.12.3.tar.xz",
+    "hash": "sha256-KK6AooG9snf4qAf+3a2+y40/eXtrW4BOG/Nx8ypygkU="
   },
   "cervisia": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/cervisia-24.12.2.tar.xz",
-    "hash": "sha256-pASQvjTHyZ+zLxEwvkxGZs1AglRZFjNZA7dTSfLCsZU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/cervisia-24.12.3.tar.xz",
+    "hash": "sha256-lZWEtKO4P6vAEmJyifUkTLcOdFgvMTPZX3t9csaJriU="
   },
   "colord-kde": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/colord-kde-24.12.2.tar.xz",
-    "hash": "sha256-N6Nc4emyW9WvyS3mfJo3U7Js0pRgPay5OTDRKQeag4g="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/colord-kde-24.12.3.tar.xz",
+    "hash": "sha256-URfAdRbgyk21BUR8TayPM9847MY5vZaiQEiaWxAz9lk="
   },
   "dolphin": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/dolphin-24.12.2.tar.xz",
-    "hash": "sha256-McWw7h66kCGsPNsKyfCAoJ6EtMcAeqaLME4T+ZSHs3c="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/dolphin-24.12.3.tar.xz",
+    "hash": "sha256-C877XG6t3bhnkk6QUtVDHFt8mKpAIsP6LKFtW2UVsPA="
   },
   "dolphin-plugins": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/dolphin-plugins-24.12.2.tar.xz",
-    "hash": "sha256-4ViT+5z2aGtoC+PhatDbe7baplBYEQaCYsEjLZpM6+Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/dolphin-plugins-24.12.3.tar.xz",
+    "hash": "sha256-6kfW5s5badsD5ZKSmPXBHk1jCXDXakVVAinVfrBFBPA="
   },
   "dragon": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/dragon-24.12.2.tar.xz",
-    "hash": "sha256-N9SAiZxfpxnbyV+V1sGkxXUMUvY2QYKbMCH0adb3lzM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/dragon-24.12.3.tar.xz",
+    "hash": "sha256-+GVo+C2dyF2lkA9IMnJgY27XP6X/gMiQZl0hqMnBS4Q="
   },
   "elisa": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/elisa-24.12.2.tar.xz",
-    "hash": "sha256-iqu3kFuHXfQ+RSuDmsrZMKyUeJYWdH6E3ZiBRJJB7Lg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/elisa-24.12.3.tar.xz",
+    "hash": "sha256-XRmrPbQcshM6xRmPaG20noKyIo6Ao9b0JeBPJEWI/8M="
   },
   "eventviews": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/eventviews-24.12.2.tar.xz",
-    "hash": "sha256-BMWqYl+0XwEVc5US6elbZ2Z4rYqUVwQRN/9FvfdPGkI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/eventviews-24.12.3.tar.xz",
+    "hash": "sha256-DGcOoqZpBBJwwgka/cL0bcyZyIL7paLwN7zNp/FBw+I="
   },
   "falkon": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/falkon-24.12.2.tar.xz",
-    "hash": "sha256-D5h1baO5K3Xa6yEz7gDI4lL5L4sBEvvwciZutpFgW+g="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/falkon-24.12.3.tar.xz",
+    "hash": "sha256-jZ2Wegr3GQEYirT8UBE3pOt2Av/lIioyQKOP+pJDuVE="
   },
   "ffmpegthumbs": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ffmpegthumbs-24.12.2.tar.xz",
-    "hash": "sha256-6/e/wu3MEaIj+1vIryxYsWZ6Aq8Bjvb4mNOD4Ry6lA4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ffmpegthumbs-24.12.3.tar.xz",
+    "hash": "sha256-LSLyNC84y0wJwXppH/68+aCbICWlAfReaIuVIxnBDek="
   },
   "filelight": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/filelight-24.12.2.tar.xz",
-    "hash": "sha256-iiCoPkphtxxIWFRyCNIWhyxxFA2AcCjFsO6/I6ShIIA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/filelight-24.12.3.tar.xz",
+    "hash": "sha256-7DpDRbuYz8C75fH6+cAh81UhVe4z8ugmI65iN0axh+k="
   },
   "francis": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/francis-24.12.2.tar.xz",
-    "hash": "sha256-W7GeSmWnzzz36czQ/E8pk4gsknuWGoJi7OeqpH75Zis="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/francis-24.12.3.tar.xz",
+    "hash": "sha256-nMVYR3Bp0Xx8gw0eDvE+to9Z6SMV8vUHxrpBz0KTmaU="
   },
   "ghostwriter": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ghostwriter-24.12.2.tar.xz",
-    "hash": "sha256-Mi/Y8Ibfd4sUDMmtDkyaVh3RBaibTH0UoCkw1YBalco="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ghostwriter-24.12.3.tar.xz",
+    "hash": "sha256-LshXgvCJnX376TM+M0cLvfxLHFUHAzAbj6NeR5yIPaA="
   },
   "granatier": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/granatier-24.12.2.tar.xz",
-    "hash": "sha256-wLYEW1zNogDtEa5MWr+o1+Iz8V5Nz70GYA1eGyL/vXk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/granatier-24.12.3.tar.xz",
+    "hash": "sha256-zPMHrxhFYZZ/YNiZkG2Yx0D7/TAaNP8x3OShgA0/sPY="
   },
   "grantlee-editor": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/grantlee-editor-24.12.2.tar.xz",
-    "hash": "sha256-RAHQDbXArs2srdH7bKQmvdzNHPQzCJSRX2nePnKzQzQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/grantlee-editor-24.12.3.tar.xz",
+    "hash": "sha256-kuTb41YXXfs/MWnJhybmIAmIbPgQRCRjvawpqlUs+C8="
   },
   "grantleetheme": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/grantleetheme-24.12.2.tar.xz",
-    "hash": "sha256-WVwjMPjKI88ADhOnrmrnx84qXtQQzu/VBtAX7qHc1WM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/grantleetheme-24.12.3.tar.xz",
+    "hash": "sha256-1lAkIcRyguq0jJsXAjzpPaA0ZgtthKD4r15CxdRz4TY="
   },
   "gwenview": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/gwenview-24.12.2.tar.xz",
-    "hash": "sha256-T07nNLPGGho04ofVa2yQIdmrSdceE1enFkNp9QmVhGM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/gwenview-24.12.3.tar.xz",
+    "hash": "sha256-y0WQuBEOiGqkq7pV0emEQCOubOv2Qn+hKqNCzBMRBGY="
   },
   "incidenceeditor": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/incidenceeditor-24.12.2.tar.xz",
-    "hash": "sha256-gdYnHj0LrjU6ioigZLT4TPeojFlW7Nj2sUAOMv/2poE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/incidenceeditor-24.12.3.tar.xz",
+    "hash": "sha256-kMhzLUG/8nAp/mpYbTEGJdtJPspJWpc+FmGdKliPEH8="
   },
   "isoimagewriter": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/isoimagewriter-24.12.2.tar.xz",
-    "hash": "sha256-ekXbtAI1eHyfwHp5TXZEodqcDwau1UBKQO3XWDopz7E="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/isoimagewriter-24.12.3.tar.xz",
+    "hash": "sha256-/+SfJXdOhdTrDVsHTO1tr1KSMUDXkAiG4iGQUNlR4qI="
   },
   "itinerary": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/itinerary-24.12.2.tar.xz",
-    "hash": "sha256-oTn/of3rmytHG2f8qJ992h18I0P9cN9CIOZPRWIvx80="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/itinerary-24.12.3.tar.xz",
+    "hash": "sha256-JBWqe2pdD7qR/Vyz5/28rzyNHKNHwha8ZMzSig64uU4="
   },
   "juk": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/juk-24.12.2.tar.xz",
-    "hash": "sha256-fkD1AU4TVtTZCyhYvDfLDdRJAvI2p0ZPWcCWK+bYY+k="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/juk-24.12.3.tar.xz",
+    "hash": "sha256-P78WYjR3abJzu+77r+pL8XDbF7/C6deSAwpGR+/7QXs="
   },
   "k3b": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/k3b-24.12.2.tar.xz",
-    "hash": "sha256-LbROH7oiaXuiW4MsBXReZJ/29XEeOZnvx15C8GxiFX8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/k3b-24.12.3.tar.xz",
+    "hash": "sha256-NDn/VGQmpC/LGQDkjQveVuCwPYU5Bg1YK7csA1lVqH4="
   },
   "kaccounts-integration": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kaccounts-integration-24.12.2.tar.xz",
-    "hash": "sha256-1FbzaIRYDlRH/tPyP4Xn0/rgJkz4UJPh6qYh6rZYgdg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kaccounts-integration-24.12.3.tar.xz",
+    "hash": "sha256-1oW5ezK0kmyBsrA1xNIeTUdJV/QsC+/2c9ulmtTz6k8="
   },
   "kaccounts-providers": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kaccounts-providers-24.12.2.tar.xz",
-    "hash": "sha256-lP4dyFn711Iz22JIwWa21aQOBURWrk2GX5etuLQrVQQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kaccounts-providers-24.12.3.tar.xz",
+    "hash": "sha256-JN90vun1PhmD2KVonXOCK/NgNHbsapQlZLeIaveK3Mk="
   },
   "kaddressbook": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kaddressbook-24.12.2.tar.xz",
-    "hash": "sha256-BXl7R7GfATUZ+6AXaLs1b9ZpEn94qHeoRQGWFinHZSE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kaddressbook-24.12.3.tar.xz",
+    "hash": "sha256-+g5NdfLnv5wuNzVHAyq0O4qbawlGnclzWWZHa4dYhJA="
   },
   "kajongg": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kajongg-24.12.2.tar.xz",
-    "hash": "sha256-aA5UnfLyGA+Ka14TWxvA3kN0bk0qTRK3hX9si27MMkM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kajongg-24.12.3.tar.xz",
+    "hash": "sha256-pFjAGueybgpeeyLwSs4WOSTvEixtzJ06BJWUPWn9dVM="
   },
   "kalarm": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kalarm-24.12.2.tar.xz",
-    "hash": "sha256-sNqXVkcQkaQ/f1Ies1MsvUmApsh8m8cYHZQulmt0NGo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kalarm-24.12.3.tar.xz",
+    "hash": "sha256-ClrGUalfYyWVxmLVcGdmQ5lac6VfqHgQuo7zklWcvpE="
   },
   "kalgebra": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kalgebra-24.12.2.tar.xz",
-    "hash": "sha256-FR+5ua0z98h09UkAwvbbbJUWi4y2WmSVMciyBge3Nrw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kalgebra-24.12.3.tar.xz",
+    "hash": "sha256-/6u4NiSxYUzxYR1O4UCdK8te7w8HFfXNajPCHeZfAS4="
   },
   "kalk": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kalk-24.12.2.tar.xz",
-    "hash": "sha256-bJeqnoBXmVPNfwnoMFteGWAVIjmyAKGBr1KeWsThRl4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kalk-24.12.3.tar.xz",
+    "hash": "sha256-MCehvXZ3tXH4ekALFEEwpSqPsebaRDNT5RSdX5Ncn3c="
   },
   "kalm": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kalm-24.12.2.tar.xz",
-    "hash": "sha256-OdY4QNq3GKeqossKOQM8+aYah0kA5hCtOssr+/w2z+s="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kalm-24.12.3.tar.xz",
+    "hash": "sha256-w2VrfC69QomidD1xTLAMK9XzEylG20SaXqAKWlKPIes="
   },
   "kalzium": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kalzium-24.12.2.tar.xz",
-    "hash": "sha256-seoXyI/H46TjsDJVsU4fUccvEdI5UKYjmoQoBafq2Ig="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kalzium-24.12.3.tar.xz",
+    "hash": "sha256-yrqbTbWku3++CpqWd9P6Xt8P6xUP/8e18Ipvi4Gwq70="
   },
   "kamera": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kamera-24.12.2.tar.xz",
-    "hash": "sha256-Pdn4fTpGVxRGSHmqyUVCjokLnRRc6xHsoJUCa12b36o="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kamera-24.12.3.tar.xz",
+    "hash": "sha256-oMOn3RwleYAmviBaOduHvWOuACHJPDyK/om6KyEtbcs="
   },
   "kamoso": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kamoso-24.12.2.tar.xz",
-    "hash": "sha256-XaIwQ5+ZrFv5vKKD8hoYB679VnxAmrsclRJDqAHhxXo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kamoso-24.12.3.tar.xz",
+    "hash": "sha256-C6rVPMTr3faT1u1zyT4MflPldZbD4n7zCUDcFy6ICa8="
   },
   "kanagram": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kanagram-24.12.2.tar.xz",
-    "hash": "sha256-8LF9XYlElZxDrlTNsrYaV0CZc8qlsfD1LBRqkuSRMw0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kanagram-24.12.3.tar.xz",
+    "hash": "sha256-mjHUnGhBJdUArJmG7UXqrvT4VD/bKOSpECKlAHoHiWg="
   },
   "kapman": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kapman-24.12.2.tar.xz",
-    "hash": "sha256-cejvIiVI7VKPC8xVekf+0durr3yy+UkZd+eRZOoaLkM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kapman-24.12.3.tar.xz",
+    "hash": "sha256-m7JGohFL5PKOW7cZGyH5670rBAEEsK1KFj763MuL8hE="
   },
   "kapptemplate": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kapptemplate-24.12.2.tar.xz",
-    "hash": "sha256-H6JoAiGOApxlb/rGmD794U8CtiQx4/IBaiZj58WNnA8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kapptemplate-24.12.3.tar.xz",
+    "hash": "sha256-/2XpGS1FAAmltzwOkyRzKckdHEC0yn+tkFGT/zgCUA0="
   },
   "kasts": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kasts-24.12.2.tar.xz",
-    "hash": "sha256-r+i7z5B8rqWSRIp8k73EYdX7KMPCR6VS+7u2nXr6Osk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kasts-24.12.3.tar.xz",
+    "hash": "sha256-RTUc410hiOcyVEzBS0jTWJ3+XlIGiEUC6WlfW97jdXA="
   },
   "kate": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kate-24.12.2.tar.xz",
-    "hash": "sha256-XSYImTWU97pHjpoXByqTJBNOz4b1lPOd9IKjwRqX+I4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kate-24.12.3.tar.xz",
+    "hash": "sha256-yJUv6HMEEbMBNEvMacTvzBHhRHwBuZoJFrY9WeXWNX8="
   },
   "katomic": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/katomic-24.12.2.tar.xz",
-    "hash": "sha256-tb64J6AtDVF0hXeERg7K4MXrafBAUabGr9bmi+tagIw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/katomic-24.12.3.tar.xz",
+    "hash": "sha256-maIMyVdqMTJd2s4kzkeLUrcgQp8vCCzy9TwMCc7U5JY="
   },
   "kbackup": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kbackup-24.12.2.tar.xz",
-    "hash": "sha256-xf1mmmH9BifgymmhFj/SIp8dF0pvifOSlTiXRuldGrA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kbackup-24.12.3.tar.xz",
+    "hash": "sha256-0Jaa7WyAVJffcHJ1R3n47RHaXQ+XL8CsHYC6GHVIg20="
   },
   "kblackbox": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kblackbox-24.12.2.tar.xz",
-    "hash": "sha256-5OdTNxiLxNYZ9hgrHuzM3xhkR3YpOxwQSJAQVVio2NE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kblackbox-24.12.3.tar.xz",
+    "hash": "sha256-VFYkL0xjr4osZz4yvhX++lTjtpGXWpr0cbFDm53RT+8="
   },
   "kblocks": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kblocks-24.12.2.tar.xz",
-    "hash": "sha256-88GFQkKUtBA+Lz2ySc7hwi/4QpvGP7o8Blgkp85rrxc="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kblocks-24.12.3.tar.xz",
+    "hash": "sha256-2MtGNegSv5qV6Ir4ihw8vJZH8I1m5NwByOIvhDnpV4c="
   },
   "kbounce": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kbounce-24.12.2.tar.xz",
-    "hash": "sha256-70GvklHS3POo811IXexsbHg2n1laN5tqUjKCpeBMXEE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kbounce-24.12.3.tar.xz",
+    "hash": "sha256-fbLuxG3okXcavHusLQ4qRBmthxp1WRd7dfGZ2JfF3lI="
   },
   "kbreakout": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kbreakout-24.12.2.tar.xz",
-    "hash": "sha256-BxSqybWZMgu9hxgvjBDEvSBTA2x1GS4A7OmIIoPYn1o="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kbreakout-24.12.3.tar.xz",
+    "hash": "sha256-HjlYEv+HL1eXsxjt8ZXhcrdY/yrShsfLnQejfhfg/ks="
   },
   "kbruch": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kbruch-24.12.2.tar.xz",
-    "hash": "sha256-iy9Pf6OnnNVb1pdQidF5b4kUYFV8EE0r8dwVKchAm7w="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kbruch-24.12.3.tar.xz",
+    "hash": "sha256-GEyVxFLF5hRqVMjJGGVWA4ciKsIZsw3A4QPdxwVylTw="
   },
   "kcachegrind": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcachegrind-24.12.2.tar.xz",
-    "hash": "sha256-Pclcbdy3xZv6iWPA+DnqNDvOdLkgnLN5Jz7ahc29hUg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcachegrind-24.12.3.tar.xz",
+    "hash": "sha256-9dhkMdrzedaBu/6Pl/Z0PhOAnbN1ODHFgxHICbMZask="
   },
   "kcalc": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcalc-24.12.2.tar.xz",
-    "hash": "sha256-Dng0wnJu0fsJ4e+/XRcWUgSmaJWJf7Egc0EHVwi2d/o="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcalc-24.12.3.tar.xz",
+    "hash": "sha256-u6O6ZlF37purKlX7MuBK5gQfXq8wXdaQFkm5uO81l1E="
   },
   "kcalutils": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcalutils-24.12.2.tar.xz",
-    "hash": "sha256-zipoVqI7YkcwSpUUbv4vAKDQTJigh34hChglYXI4ivY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcalutils-24.12.3.tar.xz",
+    "hash": "sha256-OJBWbzBH/j5BFpGt6WeFlXjORWi/6P+xUQ8E7fxobjI="
   },
   "kcharselect": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcharselect-24.12.2.tar.xz",
-    "hash": "sha256-eZvrTPk+cBWL4J+0UAbBU8Dmf5fu//7A0VKzF/bV6fU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcharselect-24.12.3.tar.xz",
+    "hash": "sha256-BPqP1qDiuS4J6cTsJvClu7/ypZdlOfOBp7WTDCHMG2Y="
   },
   "kclock": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kclock-24.12.2.tar.xz",
-    "hash": "sha256-Cuzw0z2X4/5vaViNvi8qdxI3ByQYoAyKg8F1X8R6KkU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kclock-24.12.3.tar.xz",
+    "hash": "sha256-Q9Mm3/0dDtm5760+dJlpDHRdSGeD4FUdtsw8CVLfFas="
   },
   "kcolorchooser": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcolorchooser-24.12.2.tar.xz",
-    "hash": "sha256-0L/sf0+KQXKuM0gwe9cgOA5b91UEl/UKb6lFOcpV1Og="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcolorchooser-24.12.3.tar.xz",
+    "hash": "sha256-JqATwAFeJkwMKtbBOmY8+Yxom2wFY9Vr2ygnkNsEwik="
   },
   "kcron": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kcron-24.12.2.tar.xz",
-    "hash": "sha256-BMlJERFpXwgcwVJAF9UQpS9SKA4f7RcSdHT8p03NRJI="
-  },
-  "kdebugsettings": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdebugsettings-24.12.2.tar.xz",
-    "hash": "sha256-H30T12HM2o5gF37vP48U4qF0LoTCgLKkDbAPKFpsGZo="
-  },
-  "kdeconnect-kde": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdeconnect-kde-24.12.2.tar.xz",
-    "hash": "sha256-rinZForybrC1KE/+FAJelxV04/iRw2/7J0MfotPvR/8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kcron-24.12.3.tar.xz",
+    "hash": "sha256-mq3RF89m5qkMQe/M4S6Kk8UTfTYcVRWe9ZmciP+n3sw="
   },
   "kde-dev-scripts": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-dev-scripts-24.12.2.tar.xz",
-    "hash": "sha256-uULkQfYyzLbFLmgPdNlbvHuUIhy50X5ovMjtSQJ0adQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-dev-scripts-24.12.3.tar.xz",
+    "hash": "sha256-mUL9hpXaEzIkMRiqCbTBJRPFIdpJT+fVVqOK96P/gYU="
   },
   "kde-dev-utils": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-dev-utils-24.12.2.tar.xz",
-    "hash": "sha256-3HVXC5S1KIZnLRue2sEJ2AzXYjLgFM1bb3a3FR5jSQg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-dev-utils-24.12.3.tar.xz",
+    "hash": "sha256-3rSi2ngf+eSPzmtviPiCIJk2joJhyA7WRbQRpFHyv6Y="
+  },
+  "kde-inotify-survey": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kde-inotify-survey-24.12.3.tar.xz",
+    "hash": "sha256-a1cqGFFKIohRI4DM9eodu61ehdSl5NxwA9MrhDN9Rqg="
+  },
+  "kdebugsettings": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdebugsettings-24.12.3.tar.xz",
+    "hash": "sha256-PFZCssm22VM0701GK0uCHdDb0PW2SbvXUbvA5c4XeNE="
+  },
+  "kdeconnect-kde": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdeconnect-kde-24.12.3.tar.xz",
+    "hash": "sha256-SNDrkIU5oh824XhMLngqTcockEAv4kpjHtKv9Drrqxc="
   },
   "kdeedu-data": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdeedu-data-24.12.2.tar.xz",
-    "hash": "sha256-2pPKBhGFgRN6QiM6TflgahW/iKwaj4x2H7VDz1iKIwc="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdeedu-data-24.12.3.tar.xz",
+    "hash": "sha256-KWHVj32A44ur5yS7ciU2nRYZxU0os70F2NzTM76dZm8="
   },
   "kdegraphics-mobipocket": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdegraphics-mobipocket-24.12.2.tar.xz",
-    "hash": "sha256-6p37xpuvXr6MSCNEvczJgKvMvLOXlx2yHReJIiVau0Y="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdegraphics-mobipocket-24.12.3.tar.xz",
+    "hash": "sha256-OI5H+GCVcpEiiG0uA+tKf2NtmHrbiyvzCawrffAz7a0="
   },
   "kdegraphics-thumbnailers": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdegraphics-thumbnailers-24.12.2.tar.xz",
-    "hash": "sha256-KVscZLqZO12kjQsYziBNR/O2UKMl0lfv5N6OyLyFUJk="
-  },
-  "kde-inotify-survey": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-inotify-survey-24.12.2.tar.xz",
-    "hash": "sha256-OTPlNj7y5fEY2IWJBdXFNX16YvieHxVJuejYtfUsjX0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdegraphics-thumbnailers-24.12.3.tar.xz",
+    "hash": "sha256-9RX2Skn5y4MlzOmGL+QEzt6fFoEws2GfTR7LS+NzIsc="
   },
   "kdenetwork-filesharing": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdenetwork-filesharing-24.12.2.tar.xz",
-    "hash": "sha256-x6Q3WX58U4D71+hcKLLQvi8AcApgYiXlr4Yimsmf3cU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdenetwork-filesharing-24.12.3.tar.xz",
+    "hash": "sha256-m8flutuXUzqOTadkFjGJac9+2oPAiAP+YMxJAfy2Auw="
   },
   "kdenlive": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdenlive-24.12.2.tar.xz",
-    "hash": "sha256-N74Y3jWD/aM/skbzEvWk4lweZK5tdGZoJEJS4gM+9Ik="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdenlive-24.12.3.tar.xz",
+    "hash": "sha256-RJx+U9lQH0NLlV8ijcsp88tCZCxBsFPdjkzTC4hhhD4="
   },
   "kdepim-addons": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdepim-addons-24.12.2.tar.xz",
-    "hash": "sha256-4hivE+p27Ab7ckg68PLtOYZZWiPb7vdvFenQDLXjOPk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdepim-addons-24.12.3.tar.xz",
+    "hash": "sha256-CrSC5XJdAscCumWjpBx+53Sx5iHO24RzTYqPvqQfl9k="
   },
   "kdepim-runtime": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdepim-runtime-24.12.2.tar.xz",
-    "hash": "sha256-8QZZsELkrc/krKIG8+59XW8gPvYMSNKUoRm3ntMHXgc="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdepim-runtime-24.12.3.tar.xz",
+    "hash": "sha256-ogdTe8XwUFe7b9sKRF/SgdaCk3DJh+UKpttn+1HkiSw="
   },
   "kdesdk-kio": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdesdk-kio-24.12.2.tar.xz",
-    "hash": "sha256-FfMgXeBZazUhy89Y2BIr0JCKegNPnRVAoog6AkS7uPs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdesdk-kio-24.12.3.tar.xz",
+    "hash": "sha256-Kv6mDEp6JEBW+uImmLwyCCBWTfg52wJ1oIHA+uBq5vQ="
   },
   "kdesdk-thumbnailers": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdesdk-thumbnailers-24.12.2.tar.xz",
-    "hash": "sha256-vcs7gr/GbHfisYZA2rETqncZkg5fCCQ2fOpVkrq+Lzo="
-  },
-  "kdevelop": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdevelop-24.12.2.tar.xz",
-    "hash": "sha256-95aWszep4c0A91DaBxFOttuSjBqznZEE4MnoBnT13Ow="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdesdk-thumbnailers-24.12.3.tar.xz",
+    "hash": "sha256-SbkglWDzQeDKWTjUAzto/4m245jVJTPwPqkmQjr6d3U="
   },
   "kdev-php": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdev-php-24.12.2.tar.xz",
-    "hash": "sha256-LcNV2If/I06mzVJckvcxUhlBdu1oTv8s0H/4K0gFfbo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdev-php-24.12.3.tar.xz",
+    "hash": "sha256-d5dFBHMrH0fOh+2umxcKvUTcleq7PT95F6flUZYab4g="
   },
   "kdev-python": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdev-python-24.12.2.tar.xz",
-    "hash": "sha256-FKCmba6BSOPYC49875Tz/tKHH430ekA8unHF0IKPE6g="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdev-python-24.12.3.tar.xz",
+    "hash": "sha256-beyZMd/bpaZQ61jLXGrNza54cDXm8i6+yAC54MucRuc="
+  },
+  "kdevelop": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdevelop-24.12.3.tar.xz",
+    "hash": "sha256-zSt3a2V+x+yi9ytnBK9k+LQ+ti+zkneSOAIMmHEWqrI="
   },
   "kdf": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdf-24.12.2.tar.xz",
-    "hash": "sha256-IVxG36lCXkqu/4g9IMXRbp266VoFn6feegMiFLlaJA0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdf-24.12.3.tar.xz",
+    "hash": "sha256-209NfioHZbpvvd3BduqAHrsbllPzEp7KoSI+8O8S+6k="
   },
   "kdialog": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdialog-24.12.2.tar.xz",
-    "hash": "sha256-F8D4cucWC6cSgVNSdrDdThmICJe+cPVqRc83fD+imXo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdialog-24.12.3.tar.xz",
+    "hash": "sha256-QN5JGmg/u1lrjy+JJNvL6umnoTLeqp0MMCF/0UIRBEU="
   },
   "kdiamond": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kdiamond-24.12.2.tar.xz",
-    "hash": "sha256-uL4NyqaHxxSS5uccCtiAmZHX/eyivi013ira4f6RP+Y="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kdiamond-24.12.3.tar.xz",
+    "hash": "sha256-sQ6BEKHRIsOH/2eAMPsfXlJ/7YtgMXBmPyO9kNWVXtI="
   },
   "keditbookmarks": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/keditbookmarks-24.12.2.tar.xz",
-    "hash": "sha256-x4jIrCTezQpjcOYIX75LK1AgZn29rM3R13I3s4z5rz4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/keditbookmarks-24.12.3.tar.xz",
+    "hash": "sha256-HQiGNOkce5AYqtwIqGvrz2fhkqUUqTi2qByhp+TBy4I="
   },
   "keysmith": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/keysmith-24.12.2.tar.xz",
-    "hash": "sha256-lvWaflMPoj8gTfO/txbRjO+DjvoUye1X5aXsavd6BmI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/keysmith-24.12.3.tar.xz",
+    "hash": "sha256-JRbllhHm8iCf+MrjTtrL654dzLFsO1r+ppySZMCWE8U="
   },
   "kfind": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kfind-24.12.2.tar.xz",
-    "hash": "sha256-9c9wTjWjcv9BqEVZOzRs9D3nyo9DfVuxkuyWM1IIhA8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kfind-24.12.3.tar.xz",
+    "hash": "sha256-7VScB9HpHfr1NbfbwoqHYb/avut7gCuUl6LhPCgrBCs="
   },
   "kfourinline": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kfourinline-24.12.2.tar.xz",
-    "hash": "sha256-3F9jiu1ETOe9MaEFJAmuuI5oI2ezrIGQXg+rcSpxPII="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kfourinline-24.12.3.tar.xz",
+    "hash": "sha256-U69V3/CYJBacteeU8izf3fDSF6LvRoTQhZ8JdoYptS8="
   },
   "kgeography": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kgeography-24.12.2.tar.xz",
-    "hash": "sha256-+CDHSrwy1XzrD04wHWZRMRYUaVh2HPou9Hof8YBIo+I="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kgeography-24.12.3.tar.xz",
+    "hash": "sha256-2nNa0j3ogMwP+uUHlXrk7Dc19edjrSaU+LiM20POhzs="
   },
   "kget": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kget-24.12.2.tar.xz",
-    "hash": "sha256-/3YKN5tl6f341Dvgr107YhsMBESsgPDIj1deDnO9LUM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kget-24.12.3.tar.xz",
+    "hash": "sha256-ALdEmWSbmWpoOxs6Q0zp9FcE2tNHDPhgAyYX9KRz+fg="
   },
   "kgoldrunner": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kgoldrunner-24.12.2.tar.xz",
-    "hash": "sha256-GxmIPsWGqpEm2CFsO2fDNs6irr1lNybklbIVD5Tlwcw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kgoldrunner-24.12.3.tar.xz",
+    "hash": "sha256-SVbLAo7zgfu+V+6IuA70rVqfAAN/bw6SARjwrtJA2XI="
   },
   "kgpg": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kgpg-24.12.2.tar.xz",
-    "hash": "sha256-SNSPGcFslYe5uQ3y6AHQelhHsrk8nmOVreziWswsYcE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kgpg-24.12.3.tar.xz",
+    "hash": "sha256-a8At/SvkQtSa/w+BcD/HrdUSLQVoCoULgOYxe75AR4E="
   },
   "kgraphviewer": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kgraphviewer-24.12.2.tar.xz",
-    "hash": "sha256-ZLL7cf4T71rbngVbhUrEsWmaOu9nJldtxptz2f7h/wo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kgraphviewer-24.12.3.tar.xz",
+    "hash": "sha256-IfmDMBkCgX9cnHgFqrN7Ns50oOBeNrA1bQc5MAgGoPY="
   },
   "khangman": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/khangman-24.12.2.tar.xz",
-    "hash": "sha256-qr/oon1XlAqJ1zBj5LDJBPya0UlD6vZ2ZL5C9YqhqrI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/khangman-24.12.3.tar.xz",
+    "hash": "sha256-gPvaCp8R5yWgDtLoh0UL17BgS8uK84/ON8RHLc+6OFc="
   },
   "khealthcertificate": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/khealthcertificate-24.12.2.tar.xz",
-    "hash": "sha256-cHvBMgOaSwST1ojyNUGz9+yuvmnWIb9CQjGwZV58LcI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/khealthcertificate-24.12.3.tar.xz",
+    "hash": "sha256-hpQxyrXXjB5ISYP5LSR6KJzHcPKqzQ2S8nKiCSIExTE="
   },
   "khelpcenter": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/khelpcenter-24.12.2.tar.xz",
-    "hash": "sha256-8t3XyZ5+OE8/hGJ3zJ8ZamiCuHwOPQwIDu0yYtT8Wec="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/khelpcenter-24.12.3.tar.xz",
+    "hash": "sha256-/c4fVHdkIcneSRbZENG9eCL+m+8nJ/3rq27QpX4fuG0="
   },
   "kidentitymanagement": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kidentitymanagement-24.12.2.tar.xz",
-    "hash": "sha256-tqEPLGUNtLqZxaKnhvtCE3ASUBJqqFPckJyBzzfA8h4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kidentitymanagement-24.12.3.tar.xz",
+    "hash": "sha256-UBvLMhsfQbuhTRQITDonCPSoRmatYuqymddzC9GBQH8="
   },
   "kig": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kig-24.12.2.tar.xz",
-    "hash": "sha256-2Ag9r0itxMgWrUTPNNtR4ItBr+je5b4EJffmZ7RapZY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kig-24.12.3.tar.xz",
+    "hash": "sha256-8Q0FuxdZIkJn4bualgF726BQFV/gkBgRy88jgMqUk70="
   },
   "kigo": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kigo-24.12.2.tar.xz",
-    "hash": "sha256-QI7Ucz4DR12D6ODbomzvg/SRr5AGy4UxC46fCSP3RME="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kigo-24.12.3.tar.xz",
+    "hash": "sha256-EfXpF2uu9shORiZiLIJpsd07gKsXaoPiDCwOzjfVk1s="
   },
   "killbots": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/killbots-24.12.2.tar.xz",
-    "hash": "sha256-rd4Ub03czOsL6ueAdsCD0w6Geu32O0zFwR3HJbq/WIw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/killbots-24.12.3.tar.xz",
+    "hash": "sha256-1K0zuOIRplOGu8qyrHiqM03zeIo5GjQBEX3QVyiCBrU="
   },
   "kimagemapeditor": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kimagemapeditor-24.12.2.tar.xz",
-    "hash": "sha256-mwdVhLGynNIk9pfoZE0M2fh07dNk2PLslHDViQRh0G8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kimagemapeditor-24.12.3.tar.xz",
+    "hash": "sha256-UKAVVVkpq6tW0X/PcK3V7PRdBuSvhv7EfgFP+KYg7rY="
   },
   "kimap": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kimap-24.12.2.tar.xz",
-    "hash": "sha256-lN1AcqAab4BPN0gr0cH3iyuiBZr57E9blo/7qffocbA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kimap-24.12.3.tar.xz",
+    "hash": "sha256-dRoO2oWqfghNl+f4Pq2gLJD81MI/PplSO5+xpLrebz8="
   },
   "kio-admin": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-admin-24.12.2.tar.xz",
-    "hash": "sha256-QgXpysmxHZeH/ggZFuGh2vuZ+4s9aAIOPk3FfKthWwU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-admin-24.12.3.tar.xz",
+    "hash": "sha256-crvtMfT/+tlCApl5buTIoHLdZu4wx5B/fKLMBTlaSBE="
   },
   "kio-extras": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-extras-24.12.2.tar.xz",
-    "hash": "sha256-csMHJjQipZuxpJdqB7eLfP7rf/+GbsttFujj0dYcWPQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-extras-24.12.3.tar.xz",
+    "hash": "sha256-xDdP426H57DrdFobuo9LBm9YuEE5+c17Qsq2cRv7bi8="
   },
   "kio-gdrive": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-gdrive-24.12.2.tar.xz",
-    "hash": "sha256-CDggZFgPPXiQ0l+U0vAXH9KvxZQJFMKrWRoN5tBvO2I="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-gdrive-24.12.3.tar.xz",
+    "hash": "sha256-dIEWx0a/TqohFKyP4dxMhbKF/wr44paCBqTZf7zrUSY="
   },
   "kio-zeroconf": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-zeroconf-24.12.2.tar.xz",
-    "hash": "sha256-0P93ZsW64IBnySvTyFPo83qwSdgth69DPVbvuQVCvAw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kio-zeroconf-24.12.3.tar.xz",
+    "hash": "sha256-jcaOs0kwD7z7REYkATFefd5/oJjviO8aT8KdV+6Tf+M="
   },
   "kirigami-gallery": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kirigami-gallery-24.12.2.tar.xz",
-    "hash": "sha256-CvijoAdx2xxXx8DxDUbf0AhePStIieJpg2YFWfZEy4w="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kirigami-gallery-24.12.3.tar.xz",
+    "hash": "sha256-ONcGpAzNSf5/5WlUAq5VsNylUpFdVBhnULAX9j3B3OQ="
   },
   "kiriki": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kiriki-24.12.2.tar.xz",
-    "hash": "sha256-lvTNNYwbFE69EBKJ+v2MiD0w71jRP9dlixRQNIVgRlU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kiriki-24.12.3.tar.xz",
+    "hash": "sha256-BPn5MUv7p+ZoaVKOqHjuynGLdHsDku4vcyzIg05Qf2Q="
   },
   "kiten": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kiten-24.12.2.tar.xz",
-    "hash": "sha256-gm0yCFUDu384Tr1ZC6QVisvJmicb7+roGOcT3eHBNSg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kiten-24.12.3.tar.xz",
+    "hash": "sha256-IU0krfsS7zmw4s+gr6WhLT10+OyOvsPn/aahAHyZ1yo="
   },
   "kitinerary": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kitinerary-24.12.2.tar.xz",
-    "hash": "sha256-G9wLGGd2NOrULi+1ic2Ds9ugUicw0maLB6OEeQbMQb8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kitinerary-24.12.3.tar.xz",
+    "hash": "sha256-2olZNPJ/mbp7RjpN+PNl+0sS8VRYwmbpEME+u47wB4Q="
   },
   "kjournald": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kjournald-24.12.2.tar.xz",
-    "hash": "sha256-nS3CnyrsP/zNIPM0hJMtZDfWie/BCf3FbO/eiLadxNE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kjournald-24.12.3.tar.xz",
+    "hash": "sha256-NmIp1qocfnaXXncLAfC2LZswWUQtYn4chxtAPmPsUT4="
   },
   "kjumpingcube": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kjumpingcube-24.12.2.tar.xz",
-    "hash": "sha256-mjG07UY5dPbECesfJCaR5DbIoEucDxJwSAioPfkUtBI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kjumpingcube-24.12.3.tar.xz",
+    "hash": "sha256-QkgVhmkOyhinYl88UfGnBthYfnUocmO8S5C8q/L6XwM="
   },
   "kldap": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kldap-24.12.2.tar.xz",
-    "hash": "sha256-bV5Dw3VQNKjS6CVmB4w95dBP09Fb85aQnFj74dC8Bdo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kldap-24.12.3.tar.xz",
+    "hash": "sha256-dk1NvEgH3/acZbEfN5EV9cnUxAzZxkoK5/I6xe2ieCg="
   },
   "kleopatra": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kleopatra-24.12.2.tar.xz",
-    "hash": "sha256-s0msfeNDdnkX6c7cwqbMMjt4cVRCDYq3uV7uRQshIlE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kleopatra-24.12.3.tar.xz",
+    "hash": "sha256-Nm/MfuRa+pbsq1ZHZp2wpQCOYJz3wX9mQUatOqhH2EU="
   },
   "klettres": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/klettres-24.12.2.tar.xz",
-    "hash": "sha256-fzLk0qv/V2o94KKIuxrfW2EjKSGwK4fibYRihtTq6yg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/klettres-24.12.3.tar.xz",
+    "hash": "sha256-muNsytn95mx8YRE9kuuPVGEX4bJZ7hjfuT2u690m9rQ="
   },
   "klickety": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/klickety-24.12.2.tar.xz",
-    "hash": "sha256-9g8fuLqWljlhpOj3GAcjmSLJ2VIh70fh7Lyhn+W6ZNI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/klickety-24.12.3.tar.xz",
+    "hash": "sha256-6wLfL8kDDemYSdJM+hJdWyY+RbrL68gZuE0MbnP0hCY="
   },
   "klines": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/klines-24.12.2.tar.xz",
-    "hash": "sha256-eAxYTmtK5Rr+mT0dSvVALZDqR/YNrQbybHMlhuG9FXM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/klines-24.12.3.tar.xz",
+    "hash": "sha256-Ptc1lf/YdFe8/5CGOXkGOTkwfz8SyE63ZDg+v9QOi+g="
   },
   "kmag": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmag-24.12.2.tar.xz",
-    "hash": "sha256-nfvSDHB09sZrqT3BoSGg537E1ceIFjf1d5lRJBLqSGE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmag-24.12.3.tar.xz",
+    "hash": "sha256-f+iJvvi0ypxj+P7b+RKV1UNQf8OBKTRjsal1GgQKTBE="
   },
   "kmahjongg": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmahjongg-24.12.2.tar.xz",
-    "hash": "sha256-iqW0VBa5gzKfeVmSVxFIOA6+GaY6dMBdfJ/x+mrVhwg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmahjongg-24.12.3.tar.xz",
+    "hash": "sha256-ouZwDfvt1jhp6RU9S+3OdZkbxeiaKHUfZZWpdV4hWTs="
   },
   "kmail": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmail-24.12.2.tar.xz",
-    "hash": "sha256-MWlJQ5kC3eUTDH4u+W0r7kWBI+0z0WC0eNV/mmqGQnE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmail-24.12.3.tar.xz",
+    "hash": "sha256-IMqqT6vP4tLHOgOR+U28kbJlcHqzpvdd7xpzANl4cNc="
   },
   "kmail-account-wizard": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmail-account-wizard-24.12.2.tar.xz",
-    "hash": "sha256-1iLd7C1ARF2IuQDN4A3lUhFJGWjxCRJaMcSYtBHBixI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmail-account-wizard-24.12.3.tar.xz",
+    "hash": "sha256-vQfit7whQi5cI1pOYZLEylycLOVmgDue2ySkmyYakww="
   },
   "kmailtransport": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmailtransport-24.12.2.tar.xz",
-    "hash": "sha256-6rtEjwjvyjIJwR2ruAj61JPvkoPtF5IS0OBvyLPA6rw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmailtransport-24.12.3.tar.xz",
+    "hash": "sha256-0cxPg6QsrmGMRNIW39LLkviDW++8krG0HIoH8VUX8Eo="
   },
   "kmbox": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmbox-24.12.2.tar.xz",
-    "hash": "sha256-2jOXG/Sf/K7O+KL1fdbENDAbLTHtG3Ye9eISWKOSFOU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmbox-24.12.3.tar.xz",
+    "hash": "sha256-/gykQQlKcdkWnkv2k2KvHe6dwuZ+CK2jJRxr0l3LlyA="
   },
   "kmime": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmime-24.12.2.tar.xz",
-    "hash": "sha256-G1hGgrzun6TixrQEur2e89kRZGftDMAF8V2ell8wPuM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmime-24.12.3.tar.xz",
+    "hash": "sha256-98s2xA2U/Up/mWIjwyPvgcQ6ueVXPYsa9azQ+ZfhIcw="
   },
   "kmines": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmines-24.12.2.tar.xz",
-    "hash": "sha256-gdp7uvVD6c4OqaCOiwq4VhY+Q/LnJZRnhu3fdM+fV5Y="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmines-24.12.3.tar.xz",
+    "hash": "sha256-U3kTzCz+oWlP3RqvCHK7pxgqqPk0EkXeIKRFXgrPQZ0="
   },
   "kmix": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmix-24.12.2.tar.xz",
-    "hash": "sha256-yDXuv90cSRWmddjY5N83JW5IOtUl7odOkKO1mTOMel4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmix-24.12.3.tar.xz",
+    "hash": "sha256-6DS7ZTI0JVjUrP57HYkpQkFWXHrdyrnjjBSa0CVXDtg="
   },
   "kmousetool": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmousetool-24.12.2.tar.xz",
-    "hash": "sha256-V/aiyRf98gAs5ISWDptALxSr5QSXNb3dNS1/5vd9U1M="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmousetool-24.12.3.tar.xz",
+    "hash": "sha256-krU8UhZZFnYW6tnj/FE6+svfF9QcZXfenPutN+018io="
   },
   "kmouth": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmouth-24.12.2.tar.xz",
-    "hash": "sha256-gv0NGM9Esj/tqLZAZqU5vzM9byS9E4opRTUmvMsnBV0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmouth-24.12.3.tar.xz",
+    "hash": "sha256-cDUfspsYMYitOOpk6tp5MXu67xr6wS5dAMHJWuZ0oro="
   },
   "kmplot": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kmplot-24.12.2.tar.xz",
-    "hash": "sha256-pHnXoqlz83A5rjpgAmpsq4NQWj9i9vurKfezrI5vgk0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kmplot-24.12.3.tar.xz",
+    "hash": "sha256-64lgFAUmiXkCsS76hxL5H2T2PR9uF9X/KmcdnXJc1CE="
   },
   "knavalbattle": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/knavalbattle-24.12.2.tar.xz",
-    "hash": "sha256-yk8Mx6QXdHTfuwUfT/i0eBHJDutvnefXPZo3GUEowbU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/knavalbattle-24.12.3.tar.xz",
+    "hash": "sha256-d7yTHB+rUt6WCIGVo+QsXOg1GajqMo+rDyqJ3Yzyvqg="
   },
   "knetwalk": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/knetwalk-24.12.2.tar.xz",
-    "hash": "sha256-QcNuibB1lz9BCpK8/DsVB5WsBqr2qvQfOEMTc4SWS9U="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/knetwalk-24.12.3.tar.xz",
+    "hash": "sha256-j2NFrZBj2GPa5eUuIH+5qnz30xM0ecn3yh/+0XOPo7Y="
   },
   "knights": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/knights-24.12.2.tar.xz",
-    "hash": "sha256-c2fenbloIY4q4LPQ/1xLi13GxGt+MmkvC6KOo+NtenE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/knights-24.12.3.tar.xz",
+    "hash": "sha256-ueey2SRn3LHKaLO/ho7VpKW1dknUzjyFZVS4sytUKXk="
   },
   "koko": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/koko-24.12.2.tar.xz",
-    "hash": "sha256-Ugaaq3A37t1f8V+WasiZ8Ay0vdGa41V9HmmiYGktlIk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/koko-24.12.3.tar.xz",
+    "hash": "sha256-KeOafdLvFj5awi5Jgw9m4pNnBC8S5yRxgyf79EmtfCc="
   },
   "kolf": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kolf-24.12.2.tar.xz",
-    "hash": "sha256-zKsScLRDc5D8Uyw6fANk5xuEAuQNlt4qytkPTY3qhxI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kolf-24.12.3.tar.xz",
+    "hash": "sha256-5L3a8Zj3AMc+Lrvkdcisv71JX7uMsvL3ZSY+DlpWJW8="
   },
   "kollision": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kollision-24.12.2.tar.xz",
-    "hash": "sha256-j8dJ/u7n/qFHKTrjKRiz9vc/pViCOkzS73Q7KXEYLrU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kollision-24.12.3.tar.xz",
+    "hash": "sha256-CnnqUQKepMVng5C/l1RUUS2zS7+OtH1Ww0CmDZDCdcY="
   },
   "kolourpaint": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kolourpaint-24.12.2.tar.xz",
-    "hash": "sha256-MuXU4mDfN/ptf7KW+1byeCD/th+rvBk+hbaWYq7kK7s="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kolourpaint-24.12.3.tar.xz",
+    "hash": "sha256-0Ql9iN+ffIEyW8vMpqLnQNPsh3vJ4Qeq++tsaQU/cME="
   },
   "kompare": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kompare-24.12.2.tar.xz",
-    "hash": "sha256-8QaxrG0occMpd6zlYNcO+Z7h6oArBHsPYw8A9XeyBVE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kompare-24.12.3.tar.xz",
+    "hash": "sha256-JjNY25DGBpuUIrVldpsg2nC8eYk99c7qk/C3ikXa4C4="
   },
   "kongress": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kongress-24.12.2.tar.xz",
-    "hash": "sha256-Qb0iwI3wBTG+NpD98n7Z4GiMXbvOssZQX5c31XdkjHY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kongress-24.12.3.tar.xz",
+    "hash": "sha256-o+lfFsVXVrZEc1KTaFY8SsCV6qnkf1SeYt80HMpWUPg="
   },
   "konqueror": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/konqueror-24.12.2.tar.xz",
-    "hash": "sha256-R5UGepJvmf6eavtIDRD/74XP554g1AaJg8ogmanL5NU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/konqueror-24.12.3.tar.xz",
+    "hash": "sha256-LtKrrtzvj5j68iTCh1kz+MFNmdWmymM93s/MdVZ9brE="
   },
   "konquest": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/konquest-24.12.2.tar.xz",
-    "hash": "sha256-7o2zEcPaB6U6GrH+2RsNfNOWWsmK7088JVEvoE9359Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/konquest-24.12.3.tar.xz",
+    "hash": "sha256-A8QIXa9pVK0e8LDgPczPCTF0IXQPqB29viKrUJA7uzQ="
   },
   "konsole": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/konsole-24.12.2.tar.xz",
-    "hash": "sha256-JFhsPIP5yiuBTFMZ5K7viFrcz8zZTpxF26XBV0u3cmI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/konsole-24.12.3.tar.xz",
+    "hash": "sha256-/nwl4Nv5PC0qNpiPR5zTIC2MjFhlY5XOE+JIxZHBAkE="
   },
   "kontact": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kontact-24.12.2.tar.xz",
-    "hash": "sha256-HXNa24omNE5/rGDGFkoribL1IBiVKotSi6UKtaQvzxA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kontact-24.12.3.tar.xz",
+    "hash": "sha256-Dcc2gfVsl2+ooIS2wY6pACAwXwBY4h1nv0fPqOosiSk="
   },
   "kontactinterface": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kontactinterface-24.12.2.tar.xz",
-    "hash": "sha256-Q+JHNB/bLuC1KlHtqvta0xR9UjJFoanXsIXaKDDWPUo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kontactinterface-24.12.3.tar.xz",
+    "hash": "sha256-JJn9DiGAd5Mjuw+ooHjrQwOiUNqrZ4KLQcN2G9rLRbU="
   },
   "kontrast": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kontrast-24.12.2.tar.xz",
-    "hash": "sha256-NMvxUrrW/19+ohqhhPN5UjMF8C9nRw1YpBjsZOF+cfY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kontrast-24.12.3.tar.xz",
+    "hash": "sha256-zjhnnrwhD6kLHD8b8TTSsptaT0sxjkKoxWRvdeHxacE="
   },
   "konversation": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/konversation-24.12.2.tar.xz",
-    "hash": "sha256-s6k5akIonufGm9aQwKiWFUXrHcV4pdOXsyC+ByUkShg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/konversation-24.12.3.tar.xz",
+    "hash": "sha256-O24Nawu/BViTeAoYAm7vaCzP/kTfJYDZIwiaCs7cIgw="
   },
   "kopeninghours": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kopeninghours-24.12.2.tar.xz",
-    "hash": "sha256-bID/eZ7zB3yjKeD1emMpcx3ygUVAwepABINNAh0gIqk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kopeninghours-24.12.3.tar.xz",
+    "hash": "sha256-EEnPCMn3Cpn7upVCYcpealSucrZ7XqK6mBobZKcOQjI="
   },
   "korganizer": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/korganizer-24.12.2.tar.xz",
-    "hash": "sha256-kFjUMNpvODrrMV65t7yMHuL1C4WBFzqTWPkKe5sKY9c="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/korganizer-24.12.3.tar.xz",
+    "hash": "sha256-GXERgSgzhicwn6hv3gjUptPEjAi+kMW43uBrMZ5i5RQ="
   },
   "kosmindoormap": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kosmindoormap-24.12.2.tar.xz",
-    "hash": "sha256-ikOy4VdyfkSsSj7oGscEmopqQlvLQlez6CT2Fc3C/O4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kosmindoormap-24.12.3.tar.xz",
+    "hash": "sha256-2TXEZzYEC6ABO7AsOqMOvT6UF/DxPKwON8JM9B3pdH0="
   },
   "kpat": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kpat-24.12.2.tar.xz",
-    "hash": "sha256-ACvjsoN5/Sxh0IWIieve1nD07Rj6lHdWtjQ+7qkLYrs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kpat-24.12.3.tar.xz",
+    "hash": "sha256-RAz4XZd9irtfgJKJE9fr37svx2Aqs9cNHMX+eVSBDRY="
   },
   "kpimtextedit": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kpimtextedit-24.12.2.tar.xz",
-    "hash": "sha256-nVxcblQFWB9rsJMlZv7fO5me0kqkznBG1ddCc780zvg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kpimtextedit-24.12.3.tar.xz",
+    "hash": "sha256-LzI51hK3YXgV+hdI+tzigRCBQEfbK6t8bsK3YLHuvC4="
   },
   "kpkpass": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kpkpass-24.12.2.tar.xz",
-    "hash": "sha256-VgQ5hNA9FLeUmvpAc83dM8UhE2YDpqNqJSxkzof0x7Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kpkpass-24.12.3.tar.xz",
+    "hash": "sha256-zyLEWpQvJyPzCVQr8EmYlsJ9OBUhyvCyzJRlJGp9dKk="
   },
   "kpmcore": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kpmcore-24.12.2.tar.xz",
-    "hash": "sha256-x5qw2OS9umiU+zSeGQtyr/C9HpZeeLgV97Lb0zLqvF0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kpmcore-24.12.3.tar.xz",
+    "hash": "sha256-6sVxDvuVNrnenVq8X4G3q4Q6YGnFIjh5LLGieCRWrqc="
   },
   "kpublictransport": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kpublictransport-24.12.2.tar.xz",
-    "hash": "sha256-8qI5HM/W9S9CGnzY+T7pskPzV9J8IjsptrPDicam+SY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kpublictransport-24.12.3.tar.xz",
+    "hash": "sha256-dR/0nP2IRQ6Ve9XykgvwGzpFIBHf00HRitDQa7qq/+k="
   },
   "kqtquickcharts": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kqtquickcharts-24.12.2.tar.xz",
-    "hash": "sha256-bMckjHsSlCg/xikbh1RIJcce5aNKaRkY1HHoYsK9OSk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kqtquickcharts-24.12.3.tar.xz",
+    "hash": "sha256-FjcvTR0H6rGk8HFGqd3QWGwovYwufc4AXoqkKAyg7ME="
   },
   "krdc": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/krdc-24.12.2.tar.xz",
-    "hash": "sha256-67KQKM2UUKsuGCRupbb2whDF23UJXEzI1HDBVs6kAe4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/krdc-24.12.3.tar.xz",
+    "hash": "sha256-S/6eAfsW2XhRy/IlY9X7EJl248Vh6LB5xJMgFhOVN2Q="
   },
   "krecorder": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/krecorder-24.12.2.tar.xz",
-    "hash": "sha256-8VDSDTQKrcZYBC+VBvmhBHZc4eZgYg3bXkX30T2pgjs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/krecorder-24.12.3.tar.xz",
+    "hash": "sha256-mCnCYv57/pQqY3T78AyQ1aGD390vuSJXmBgId5EatLY="
   },
   "kreversi": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kreversi-24.12.2.tar.xz",
-    "hash": "sha256-o+OPlrDTSVkFO+HAkEik7D38iODnRkjIoOX1Bmb2krE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kreversi-24.12.3.tar.xz",
+    "hash": "sha256-CksIRjHsYN7r/gSL6H4Rk1+Osrwx+RlChpZ5iBHMlZc="
   },
   "krfb": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/krfb-24.12.2.tar.xz",
-    "hash": "sha256-9ykEe4U8Q/jZV5DmclNMxqeqn7YkvUPLEjv7TqGrUbo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/krfb-24.12.3.tar.xz",
+    "hash": "sha256-8Wq/cANQ2/viUdMhBKftc/j6oqQ5np6nVDF98OGXz8E="
   },
   "kross-interpreters": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kross-interpreters-24.12.2.tar.xz",
-    "hash": "sha256-JaMmQOVTlvquMBBDfj11RFmwDSZipMb/rF/NlKm60Cs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kross-interpreters-24.12.3.tar.xz",
+    "hash": "sha256-0djS459WpKi3bREIqFz5BQAPRLBWoq9Sfss4erWso4g="
   },
   "kruler": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kruler-24.12.2.tar.xz",
-    "hash": "sha256-qR2snzQRF4WQAxSR7uKhLxQfX8RRmUUOfL8WuE6Kf1w="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kruler-24.12.3.tar.xz",
+    "hash": "sha256-q5D/vCrs+E/y1WnW1T4r66lEdViyeF1hk/638z1p3cc="
   },
   "ksanecore": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksanecore-24.12.2.tar.xz",
-    "hash": "sha256-EIMhgjk/emPU6yI/H6/a2hyDC0zIgjDpTGDpM3+/hMM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksanecore-24.12.3.tar.xz",
+    "hash": "sha256-k1fF49t1kkGxLr3EWGytShMmJ9I6FcvghE+JQ8Ma5Bk="
   },
   "kshisen": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kshisen-24.12.2.tar.xz",
-    "hash": "sha256-fYY0cmBUDSqI21z8H7dGti+AOxrCPOiwG06GB97BoMw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kshisen-24.12.3.tar.xz",
+    "hash": "sha256-qrMMEf7OGzdrGiS+m85NsQLN0hNLRrPkCBPuFboNShA="
   },
   "ksirk": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksirk-24.12.2.tar.xz",
-    "hash": "sha256-Hmst0H9vkSKohbD7WX6c0cdj7+9y5GtOskSt/dx/Hrs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksirk-24.12.3.tar.xz",
+    "hash": "sha256-TZouiYyXuWQlrR5dESafTa1d/UVt5u92y4XKgkDcWaA="
   },
   "ksmtp": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksmtp-24.12.2.tar.xz",
-    "hash": "sha256-9kw7j7ctQWoLI+wCHASJSAOBtV90Ay/aMUEgtSwgTNM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksmtp-24.12.3.tar.xz",
+    "hash": "sha256-YAAS0jGovcRKzrD87kbrSdKBpfpndabtJNnKhXkP2Ts="
   },
   "ksnakeduel": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksnakeduel-24.12.2.tar.xz",
-    "hash": "sha256-DcFvWuJYbj0LJ0V6YsTh9AGaSKssu2490VL9ssWthSI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksnakeduel-24.12.3.tar.xz",
+    "hash": "sha256-HJmQQadNv2arD1+ZIH+y6c3KoMvWGvRffO+/h1uGUTg="
   },
   "kspaceduel": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kspaceduel-24.12.2.tar.xz",
-    "hash": "sha256-JhuvFZ7Yb+k5JNMCxNHM7mp0BdnxZX4xe8OiKjB8z7U="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kspaceduel-24.12.3.tar.xz",
+    "hash": "sha256-2OT+c1DJ3ZoWPOdKiAAN250qEuf825c00O3j84SmXs4="
   },
   "ksquares": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksquares-24.12.2.tar.xz",
-    "hash": "sha256-ZmyyIMO1nWDwA9gDz5F9gVUmWtImdn6VViLWbPB0F1U="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksquares-24.12.3.tar.xz",
+    "hash": "sha256-9A3goqMFONbum/ET/j/nA9dZjj4ihyzC+ogknZZM7cs="
   },
   "ksudoku": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksudoku-24.12.2.tar.xz",
-    "hash": "sha256-3q6GfqxqECzZ0c1MtJPzkVaISn73OyMTFKWx/N86S+w="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksudoku-24.12.3.tar.xz",
+    "hash": "sha256-KvLmP7G05vbsSMXUUaA6jCAiGUUjme2ppKWddFdCJTQ="
   },
   "ksystemlog": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ksystemlog-24.12.2.tar.xz",
-    "hash": "sha256-ihQMlFRb2gfsqdgxmbeZWLocXe4kDBvTkCSAxr/SLZs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ksystemlog-24.12.3.tar.xz",
+    "hash": "sha256-lbt6byC4EDnSGJ9y5iPCDtbzkVuWQTCk28ycWsMurv8="
   },
   "kteatime": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kteatime-24.12.2.tar.xz",
-    "hash": "sha256-9szZLzGUXQfYcELtAyRQK5AXC/X/wrvl221NCfmSm0Y="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kteatime-24.12.3.tar.xz",
+    "hash": "sha256-eAHre/ugbsSfVXRXqXpTkPWX3EMo+RQRPdKjJoik/FQ="
   },
   "ktimer": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktimer-24.12.2.tar.xz",
-    "hash": "sha256-ZNr4hBTnWMlRJh1mYdRHNVBF0Jl5UBEvnP0HTpOw+D8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktimer-24.12.3.tar.xz",
+    "hash": "sha256-NfkK3UiEaUmnZwNMndiz0SCeuE8673VZYFgMDT4M/84="
   },
   "ktnef": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktnef-24.12.2.tar.xz",
-    "hash": "sha256-i4CZA58NwCBlHggE6khrEe7zwC+ISW4Je2SXBc3C5Dk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktnef-24.12.3.tar.xz",
+    "hash": "sha256-wtLxtk4WZ74y5+XQUdmPT0HvZ8EHd3gr+eSkG1dFcC0="
   },
   "ktorrent": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktorrent-24.12.2.tar.xz",
-    "hash": "sha256-2tZLDeRVKqCPE4wp+Pg1lsoawsdoWA8YtSWB+EnSXwk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktorrent-24.12.3.tar.xz",
+    "hash": "sha256-puuL6RXUiu1d10XTvsGg9EYvB4RIoTJC3JTQz7lPj5w="
   },
   "ktouch": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktouch-24.12.2.tar.xz",
-    "hash": "sha256-MpyHstkrSM0l111aibdKq+GeEwQaSNMpM5y+gPjW364="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktouch-24.12.3.tar.xz",
+    "hash": "sha256-xZ7dcixCXg34bvzPDXn3iD2CxbqvBnMWUFH14TqqH+s="
   },
   "ktrip": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktrip-24.12.2.tar.xz",
-    "hash": "sha256-hRZaildpYJ4RnV/D7N2sq2Lwzgfwvz80J1ta6JsZlS4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktrip-24.12.3.tar.xz",
+    "hash": "sha256-nrAygRdV8E1ijVoXPAfanvkrVUCH1T0gPNVqYwzwmyg="
   },
   "ktuberling": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/ktuberling-24.12.2.tar.xz",
-    "hash": "sha256-coEJQFHZuf/1lJPoPrnZYq58gRIQ8FO6VCnODFNs5/M="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/ktuberling-24.12.3.tar.xz",
+    "hash": "sha256-UV6egQBA1y/L8intOCeWFUN3zLLQmCQTpge4DNKTJg8="
   },
   "kturtle": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kturtle-24.12.2.tar.xz",
-    "hash": "sha256-B4dOAspapasr1+vu7byHdRQCkTmsSGS5kB5PY0XrLPs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kturtle-24.12.3.tar.xz",
+    "hash": "sha256-3WENqOcXo/6uSUAICHMgdKPTW0NLcpwKyUQB+3f8Mec="
   },
   "kubrick": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kubrick-24.12.2.tar.xz",
-    "hash": "sha256-CyAPf5un1EUEVVczIpqkiYimvoHYT28PnI0WBq/BgmU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kubrick-24.12.3.tar.xz",
+    "hash": "sha256-j0KxOSAINvNZyYTmSTpcnvssM5iEqYgh0NruSJhvimI="
   },
   "kunifiedpush": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kunifiedpush-24.12.2.tar.xz",
-    "hash": "sha256-2Kyg64OLYCC5ZdoNg4Xv6FCyhaxGYWaUyRLuma1WfKM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kunifiedpush-24.12.3.tar.xz",
+    "hash": "sha256-hlzmrL+1EwtA7EBgA7maKBKVzpqYYo2ZQL87zFuHqTA="
   },
   "kwalletmanager": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kwalletmanager-24.12.2.tar.xz",
-    "hash": "sha256-aPx0gDBoz7uEzpilol/kmJ7vlrQkGIA60iRbxR8GBic="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kwalletmanager-24.12.3.tar.xz",
+    "hash": "sha256-n5dTti94hvmthqOOMY9207VnfpKc9VJRLrs9lbbdKlA="
   },
   "kwave": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kwave-24.12.2.tar.xz",
-    "hash": "sha256-DHMaitjg2jfnLZRksp+ScZ7bRPMMQlXF6rSrjpX/eRY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kwave-24.12.3.tar.xz",
+    "hash": "sha256-veIKCeHk6Xw8bhiUSP2cBeGRN5/P2etMg6ZxWrWxKxY="
   },
   "kweather": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kweather-24.12.2.tar.xz",
-    "hash": "sha256-OVN6MIa4UTvwGcALDhVkOPpoDZTONQdQIs47xrwo1ZE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kweather-24.12.3.tar.xz",
+    "hash": "sha256-9CP1uSbk5oXXrK71wTp5J5tR8vFYBwY1vHfvGRf1DtY="
   },
   "kweathercore": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kweathercore-24.12.2.tar.xz",
-    "hash": "sha256-5h2aO0JrFQ1x7OFk7ugk62WDOiktMbcgS7al81e9gt4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kweathercore-24.12.3.tar.xz",
+    "hash": "sha256-GMlWKgHCKVy1Wui+Qsk7nsAGWj+0pLt7EZM9uX0MwoU="
   },
   "kwordquiz": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/kwordquiz-24.12.2.tar.xz",
-    "hash": "sha256-KEJs72iRL7NW08jljCFob2xWKZ66uqz2/74j3oAc1r4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/kwordquiz-24.12.3.tar.xz",
+    "hash": "sha256-jlT4niCXEGLizbQl0U8LpTIJxnDXZEJimm5ghXM99Jg="
   },
   "libgravatar": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libgravatar-24.12.2.tar.xz",
-    "hash": "sha256-3AXnNaw8NBIj6yDVygDTBWyUYO1jYDza8PADUX5YWDE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libgravatar-24.12.3.tar.xz",
+    "hash": "sha256-RNnxvWDqT8cJVogtZnwytN8AG1ze5KCD6F6s9qhGfA0="
   },
   "libkcddb": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkcddb-24.12.2.tar.xz",
-    "hash": "sha256-I0VEZA0NLzWDVP5l11cYdvdDmc9P7iY8dvfO1c7ymzE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkcddb-24.12.3.tar.xz",
+    "hash": "sha256-v0BLtWW1DWyhoDiBFrUUiZmPtVaCig4zQ1GsFAj9WA4="
   },
   "libkcompactdisc": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkcompactdisc-24.12.2.tar.xz",
-    "hash": "sha256-AjKy/AnE5aOw259OEYk78Vttqwt5XPLljY7rwICm7Zg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkcompactdisc-24.12.3.tar.xz",
+    "hash": "sha256-GlS8QOgtDwrgGHUtTt/l69rgQycb3a4/LzyuYZCcB1o="
   },
   "libkdcraw": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdcraw-24.12.2.tar.xz",
-    "hash": "sha256-7wXIhmkgFwFVbqwJf1HPJkopfTtF24wGRl8jRf9c65Y="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdcraw-24.12.3.tar.xz",
+    "hash": "sha256-mC4JQFzedpEfA2gGqhL9a3D47iaxs3xz/lxA3cI0DVo="
   },
   "libkdegames": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdegames-24.12.2.tar.xz",
-    "hash": "sha256-sxKcU3xE2LvTrYfCcgRO+lwWTK4fVuj9VKUOemx3c9o="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdegames-24.12.3.tar.xz",
+    "hash": "sha256-1kDVpZBFDkdukDo0HpFgBKRq1y0NsH9CAedeTlp8AuU="
   },
   "libkdepim": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdepim-24.12.2.tar.xz",
-    "hash": "sha256-/imGq5pMzyr1bWuRon45EgLEYph3uUyqDI2O/goWr3Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkdepim-24.12.3.tar.xz",
+    "hash": "sha256-2DpwotJZ5Xmv3YLhu8CC81ySofxs8osyph4qx7hBBAo="
   },
   "libkeduvocdocument": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkeduvocdocument-24.12.2.tar.xz",
-    "hash": "sha256-X++w3FIEHNk3/pJXomRot0DTFxRpHP1hCOtm3nrezqg="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkeduvocdocument-24.12.3.tar.xz",
+    "hash": "sha256-m6pjp8admNhqWBolaKWfJITp15lJQV+GLIQQ+C0DmQk="
   },
   "libkexiv2": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkexiv2-24.12.2.tar.xz",
-    "hash": "sha256-95f9j0QvV43kZLorhhuday0C4jUaP/tqpeVM4pR8LI8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkexiv2-24.12.3.tar.xz",
+    "hash": "sha256-MbiqED6g1NWPxfH5UXIpuvCrbQJRkQWtJyBfwc/BZBE="
   },
   "libkgapi": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkgapi-24.12.2.tar.xz",
-    "hash": "sha256-gkTrQ0mNBjQ8oA0OrOE4/dXHzGcyDOcF97vvEl8dGIw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkgapi-24.12.3.tar.xz",
+    "hash": "sha256-cfLA7XExxMdNmIKFuJWR4TiIFEjTuGdGZoD0tLdC4Xc="
   },
   "libkleo": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkleo-24.12.2.tar.xz",
-    "hash": "sha256-1aRl3+dKQdBtr0DOxJJgWnvVnvtar4cjUFMzJ4MZUZI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkleo-24.12.3.tar.xz",
+    "hash": "sha256-9ht3fGcuIarK3h4SVtt95Y46Li5AhMb/enky3McxYCQ="
   },
   "libkmahjongg": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkmahjongg-24.12.2.tar.xz",
-    "hash": "sha256-UPrEn8Yeh28u23DaJBBGRzSIgZjLb3piswKi6RWRJjA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkmahjongg-24.12.3.tar.xz",
+    "hash": "sha256-2yvbW4IU8orWj9rEJL7CP7GGISG3KZgsivJrCw4T9sY="
   },
   "libkomparediff2": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libkomparediff2-24.12.2.tar.xz",
-    "hash": "sha256-xkwCKCVUFsxssGF/fzBqFAPwLj3MYT+MO6k4PvlZN7Q="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libkomparediff2-24.12.3.tar.xz",
+    "hash": "sha256-M8ci58aTW5/myntibRDQzQ4IeKA5ayq2WfTE1t1xSRI="
   },
   "libksane": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libksane-24.12.2.tar.xz",
-    "hash": "sha256-zDij05lSX4qfK2InHkYHlKY3aoWMIUC6tzuwQF+FoGI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libksane-24.12.3.tar.xz",
+    "hash": "sha256-vLx+wczZao8k13cI+KKIWf9wieTl+Et7oVIBzIhbDKw="
   },
   "libksieve": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libksieve-24.12.2.tar.xz",
-    "hash": "sha256-9iONSisK47y5I/6kxQLlptdjBljFxci8sK2CRDQtqYs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libksieve-24.12.3.tar.xz",
+    "hash": "sha256-Iic1l9Olh5z2f3R8IsDWjaSbGSA5ykggOz3osXDRzkc="
   },
   "libktorrent": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/libktorrent-24.12.2.tar.xz",
-    "hash": "sha256-y/CjVreg7/pw36+3Ohexw/gyl8yW1kygJr5IHW4v7zU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/libktorrent-24.12.3.tar.xz",
+    "hash": "sha256-FsxpSdWwtLkY9vNT3lwJ3QxBefTDA/uwfj8mvFcmzkA="
   },
   "lokalize": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/lokalize-24.12.2.tar.xz",
-    "hash": "sha256-gwXQmHRlJtGXTnQZ8xYvMPsXl+AQmXHLyYADNlaS8zY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/lokalize-24.12.3.tar.xz",
+    "hash": "sha256-80NIQDzqrXns6uCI0dDy3TyezTAxnOCyhHE1qggD8hg="
   },
   "lskat": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/lskat-24.12.2.tar.xz",
-    "hash": "sha256-w14CgaUCEp6TtLPMPvMGPT+eKjbyRTU5CJ1ZUpvgq04="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/lskat-24.12.3.tar.xz",
+    "hash": "sha256-95hmlmMGAcSoaGiFN/4F2lReAQCK079m5WHf3BnbVoQ="
   },
   "mailcommon": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/mailcommon-24.12.2.tar.xz",
-    "hash": "sha256-xYqEskIE8vdo/HLjysMVnea+JbNGpiy1jbDBom0rT70="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/mailcommon-24.12.3.tar.xz",
+    "hash": "sha256-5gNIa9dttUhsivmAU9J5KhtH0J+9AuLbgH08BKrSqO8="
   },
   "mailimporter": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/mailimporter-24.12.2.tar.xz",
-    "hash": "sha256-92xAD664mD9cJSuhpOD+sQSg2HH7+LbXWiYgotz00kE="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/mailimporter-24.12.3.tar.xz",
+    "hash": "sha256-iN/g8xeQcB0DzlkCq+k0EEE71Ed7rz2nSWfF8Po9Za4="
   },
   "marble": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/marble-24.12.2.tar.xz",
-    "hash": "sha256-g9CkWdyHp6wOQhxLXmNPFLjVE6H5P6j/G7Q83Ie4258="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/marble-24.12.3.tar.xz",
+    "hash": "sha256-lOB8/OOvP9b9Bdg/AyMBuaR4FEKro5EMUmBkzJLelfE="
   },
   "markdownpart": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/markdownpart-24.12.2.tar.xz",
-    "hash": "sha256-wQnBGmgsksrnAzIWPF07uKasYWMQGSb0wx/Eb9dscbM="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/markdownpart-24.12.3.tar.xz",
+    "hash": "sha256-jbaDL9xw/kQWGk/HwzayVHbSlr5ovJU1HNB8L0eL6BQ="
   },
   "massif-visualizer": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/massif-visualizer-24.12.2.tar.xz",
-    "hash": "sha256-f5zCbw+PLtFdXDI8rBiGG0E0vVpx2cxougKt/W2ayPs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/massif-visualizer-24.12.3.tar.xz",
+    "hash": "sha256-tW9OY7pT9OqmQLIUYfuZ0MQJ0hmk83CSWDkInCk+qiU="
   },
   "mbox-importer": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/mbox-importer-24.12.2.tar.xz",
-    "hash": "sha256-23UshIK8/xYFg0gvorfv8RY8MS0pT4F4URDGvQgm0iY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/mbox-importer-24.12.3.tar.xz",
+    "hash": "sha256-60m7tQBNHEOfO+AaI6xCT8DC1eN7l05hzmQx7yUEjHc="
   },
   "merkuro": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/merkuro-24.12.2.tar.xz",
-    "hash": "sha256-ElZ8C6Nvs+Pskp8BvfjdHB3la0tvghICqo9QlH16h9o="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/merkuro-24.12.3.tar.xz",
+    "hash": "sha256-kl51tm0LYWbDTICHMekh+DEyxcRcjDcj67n9Qk708VM="
   },
   "messagelib": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/messagelib-24.12.2.tar.xz",
-    "hash": "sha256-9BESdF/uF4pHa2v79uAn2wJ/VwG0dKemuOph1Jg0lfU="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/messagelib-24.12.3.tar.xz",
+    "hash": "sha256-H47xZ94m/hwxr91IvzWfxRHlaR74263tM5D1A3dV74w="
   },
   "mimetreeparser": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/mimetreeparser-24.12.2.tar.xz",
-    "hash": "sha256-7bI+Kkw5BSpa1Auy4HWcRcQf42RNjzc53QakKvILCko="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/mimetreeparser-24.12.3.tar.xz",
+    "hash": "sha256-EWpw7Scb5YYoND+crKt2v/VvPAJIzyNvlxfG4GQFkfA="
   },
   "minuet": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/minuet-24.12.2.tar.xz",
-    "hash": "sha256-JBbN8yX3IxRY0S7OsV1sgXe/7TvVZ7aDEGAtS8SjnHQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/minuet-24.12.3.tar.xz",
+    "hash": "sha256-zcc+kIKC5NCHzJ9pMsE0g1u/94TNG/a1bj09yXSaL3c="
   },
   "neochat": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/neochat-24.12.2.tar.xz",
-    "hash": "sha256-yyb6/2J0sJkofknQ1EMS38VuLgfZdaYuKZdJBm3CNHY="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/neochat-24.12.3.tar.xz",
+    "hash": "sha256-DaTvh2IGR+/KAZjUIOiXuXxWvPy8/apaeKpQ/UiDAeA="
   },
   "okular": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/okular-24.12.2.tar.xz",
-    "hash": "sha256-A2zCfeqQCj6uJ96eL7VA2VaKGZXYQ2abqio2wuQVVt4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/okular-24.12.3.tar.xz",
+    "hash": "sha256-jQiU3ABrcV3sLY1Xwii4qdXZSI4xRN0a+Ts7g2PkZqA="
   },
   "palapeli": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/palapeli-24.12.2.tar.xz",
-    "hash": "sha256-uegau9gJLvZ2BC4xXQdq5EE0Ps5cGXvIohpmEbUV+Sk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/palapeli-24.12.3.tar.xz",
+    "hash": "sha256-EJE4lcYmox21td377Am/BRcPFpnKqX7mqYVIrXBj6CA="
   },
   "parley": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/parley-24.12.2.tar.xz",
-    "hash": "sha256-fYKu+uYF7m9OYQ2G5aMceBiKS/oUB1YRPqPtd0a/9l0="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/parley-24.12.3.tar.xz",
+    "hash": "sha256-bf7RJ5KywxgRSe6VQpeg/8nksIkrnud2Ac2KTMf0EX0="
   },
   "partitionmanager": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/partitionmanager-24.12.2.tar.xz",
-    "hash": "sha256-i1D8K3XsV+2xkrbidBBocZlGtJVPZ4jH/YQ8Ki5s25w="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/partitionmanager-24.12.3.tar.xz",
+    "hash": "sha256-ApWxsxUVwH2Z6D5xckiSGSELRhtOxd862GzdF5Ma5p4="
   },
   "picmi": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/picmi-24.12.2.tar.xz",
-    "hash": "sha256-S1WuiJTSTEbUZSgaq5mtzSZz/BRc67W/SKKj1HdG//g="
-  },
-  "pimcommon": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/pimcommon-24.12.2.tar.xz",
-    "hash": "sha256-aUjpkwtXBpRDR/3uxpzSv9UzMTEpGXgq7BEf6lfZZQw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/picmi-24.12.3.tar.xz",
+    "hash": "sha256-JszVWnjs4ZofhlxC4sHG2OZsYVghwlfJ4hu6lxgoemo="
   },
   "pim-data-exporter": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/pim-data-exporter-24.12.2.tar.xz",
-    "hash": "sha256-4jxvzMgVdXXKIXFtQWds8KrH2ac4jr7LKtbzzGC3aQs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/pim-data-exporter-24.12.3.tar.xz",
+    "hash": "sha256-zXCeixyWT3att8gW934udGn279q8AbLvrIahHjUfySo="
   },
   "pim-sieve-editor": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/pim-sieve-editor-24.12.2.tar.xz",
-    "hash": "sha256-n620XLI4t2aoLeE3USmtsOx9nPTllfVBAIiQGTwy71A="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/pim-sieve-editor-24.12.3.tar.xz",
+    "hash": "sha256-2/HUgf0OqrpAt6vkBP0Br6j7NyKfTAg6wLGcUxbyUhA="
+  },
+  "pimcommon": {
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/pimcommon-24.12.3.tar.xz",
+    "hash": "sha256-tQ7KgXNZNZ/L6MBngTx2S8jkGbWdYI/2neELT3/5Wy8="
   },
   "plasmatube": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/plasmatube-24.12.2.tar.xz",
-    "hash": "sha256-TXLb4CVaJ0z2gJ3TToxsPj540fD/8BkEg8l9BgZnVVQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/plasmatube-24.12.3.tar.xz",
+    "hash": "sha256-FlXx1omSWEBBJ+/qsD6z9nvGiL84XZbYQphB8yHSBRQ="
   },
   "poxml": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/poxml-24.12.2.tar.xz",
-    "hash": "sha256-L9bZ0ectak9RMSGU1jzFbCOREUvJV4UOesfnXZDYg5k="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/poxml-24.12.3.tar.xz",
+    "hash": "sha256-oftT6lIN6Igwb80GTG7heqS773vO3KuEDC1X8J6lrFo="
   },
   "qmlkonsole": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/qmlkonsole-24.12.2.tar.xz",
-    "hash": "sha256-3KT2kEf+0xXXFYJiEygaiam9OyX24tPjxuiug+E6VEo="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/qmlkonsole-24.12.3.tar.xz",
+    "hash": "sha256-ttczlr+NA7jTOjhQOtR0kKfpsJuTXfQIhuwSUCjI+8w="
   },
   "rocs": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/rocs-24.12.2.tar.xz",
-    "hash": "sha256-XGOGSG6vGOfYVGIVdkcn+hF/o2sTS5eniSetveeavaw="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/rocs-24.12.3.tar.xz",
+    "hash": "sha256-niL7P96beJz6yj21MmfG/11w+tV9LasD2JDpL6Pz/3A="
   },
   "signon-kwallet-extension": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/signon-kwallet-extension-24.12.2.tar.xz",
-    "hash": "sha256-bV4CxDoZmJuxOppF4EFqkNH6vbRXoDV27PkZLSXgseA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/signon-kwallet-extension-24.12.3.tar.xz",
+    "hash": "sha256-t8ch7wznckrLZ8Mw33+hS1BmZ24PcjudVxY7fzG+qsk="
   },
   "skanlite": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/skanlite-24.12.2.tar.xz",
-    "hash": "sha256-1CxEMb65Fmx/CXt0Fni+XxHPFrAJ8yYk9NRpojd9eCQ="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/skanlite-24.12.3.tar.xz",
+    "hash": "sha256-Rd51Mzi6NY0ymK8LieHB8InACWw3SPP74QUMQ7r1WDQ="
   },
   "skanpage": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/skanpage-24.12.2.tar.xz",
-    "hash": "sha256-RwDjZdqcdxYUKTbQwbQt6/yBEhqPffzhQjuRlRSnnZ4="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/skanpage-24.12.3.tar.xz",
+    "hash": "sha256-1wMKcfoe9o+DCB51kSnkdb+5QvqAHpGQEPKyk02M5Ik="
   },
   "skladnik": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/skladnik-24.12.2.tar.xz",
-    "hash": "sha256-29pnBCFacRl5mwVT7J6lmbtzO0iYqqLpaz+412+lHzk="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/skladnik-24.12.3.tar.xz",
+    "hash": "sha256-VXJqNUkrMgzDdoXItpfzDfkNkb1DMnbE2HUUtzgWNGk="
   },
   "spectacle": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/spectacle-24.12.2.tar.xz",
-    "hash": "sha256-fJGlkUo3v8ak6zTZaKYMiy8oa6LvHj3OIXsSld9mzT8="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/spectacle-24.12.3.tar.xz",
+    "hash": "sha256-TufPkzBfzIMdWYOxc8+gZYLFs8IYDFyb6D8WU8Zqxs8="
   },
   "step": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/step-24.12.2.tar.xz",
-    "hash": "sha256-WuKXynZzecxNa6YQURidtOOnwNuCefEYDnKLZo6u6jI="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/step-24.12.3.tar.xz",
+    "hash": "sha256-paHZukD+9JHm755jnvpqzqGiv46k/uagI1vLH0V0KkA="
   },
   "svgpart": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/svgpart-24.12.2.tar.xz",
-    "hash": "sha256-c44j/pTMIjuaF2f0FqGstDs2T81x+0INIheFPwxmX50="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/svgpart-24.12.3.tar.xz",
+    "hash": "sha256-7pK4gJ1lrPB+9/f8WHefsXjl+J44XE1WT/tZPcmzypA="
   },
   "sweeper": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/sweeper-24.12.2.tar.xz",
-    "hash": "sha256-+8uqrOiImFfp12wBrSbcvWSbaITsJtuu3Ncjd17/N+k="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/sweeper-24.12.3.tar.xz",
+    "hash": "sha256-CN+H0dgkbcFWhqmqZ1TYDN3XBpaELDo0KsG9rrjAvWs="
   },
   "telly-skout": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/telly-skout-24.12.2.tar.xz",
-    "hash": "sha256-+EQSy8PxOvAZlIBGJ5WjRpdkmP9CrtAu1ea/lIRBP4g="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/telly-skout-24.12.3.tar.xz",
+    "hash": "sha256-Jq8CiiEat4E3a36Gyvn/PLEddwomaVVvI4doBVC9O3A="
   },
   "tokodon": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/tokodon-24.12.2.tar.xz",
-    "hash": "sha256-y80qlmiaNUVhOXLchwQ5hlDLg8KwwpD2G3yticW+d2M="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/tokodon-24.12.3.tar.xz",
+    "hash": "sha256-YrLdzIyu6Iidg1oB0GNAGZBAzqRr+FjbrqOzkbs2pqo="
   },
   "umbrello": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/umbrello-24.12.2.tar.xz",
-    "hash": "sha256-yVY3lgzEnyrhKOdkYaEzFBY7VGfKz+dW9o3g43h49cs="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/umbrello-24.12.3.tar.xz",
+    "hash": "sha256-hhdZYGZUZY//lDrxpuNNmPmm2nv6ks1HObEsXHY/RYA="
   },
   "yakuake": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/yakuake-24.12.2.tar.xz",
-    "hash": "sha256-gPpehFw2E0mqpIXBB8LzR6aS1gtX5ciVb5iAMTG8dkc="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/yakuake-24.12.3.tar.xz",
+    "hash": "sha256-taAPtL1Rjb1Wl8FCpSb0EhuSP5hGVFNjFgx1nKO5RQY="
   },
   "zanshin": {
-    "version": "24.12.2",
-    "url": "mirror://kde/stable/release-service/24.12.2/src/zanshin-24.12.2.tar.xz",
-    "hash": "sha256-kU/qw1NJTQkyGKQXJ6P/IVax7D4ptEflUhHNlT3avBA="
+    "version": "24.12.3",
+    "url": "mirror://kde/stable/release-service/24.12.3/src/zanshin-24.12.3.tar.xz",
+    "hash": "sha256-1ieMLJFtug79GtwkiBYqhkmnT+PP+Ib3Q+fTJvsXx1A="
   }
 }
\ No newline at end of file
