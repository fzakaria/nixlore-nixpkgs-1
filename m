From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Gear 24.12.1 -> 24.12.2
Date: Thu, 06 Feb 2025 19:38:18 +0000
Message-ID: <379897.patch.16e55e4340b2@nixpkgs.nixlore.dev>
In-Reply-To: <379897@nixpkgs.nixlore.dev>
References: <379897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379897/commits/16e55e4340b25a8956e52157741ac73e468cb486
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/gear.json | 1506 +++++++++++++-------------
 1 file changed, 753 insertions(+), 753 deletions(-)

diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 044ad02a1243..41cdd802ebc4 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1257 +1,1257 @@
 {
   "accessibility-inspector": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/accessibility-inspector-24.12.1.tar.xz",
-    "hash": "sha256-gUBCL3w6uLg73Gd+rdUr75J1DrPXWSFBsqu6HUYEKyU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/accessibility-inspector-24.12.2.tar.xz",
+    "hash": "sha256-GjXsAy60E5ny6/GVWKP6y4at2LH+LXFVK9D7koHuE+M="
   },
   "akonadi": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-24.12.1.tar.xz",
-    "hash": "sha256-6QO5P16qHoz1n0Nje0Jo/u9RGR/tQXjlmTCFljEqYaA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-24.12.2.tar.xz",
+    "hash": "sha256-qr0GRf7nvYaPUg+MEpqheeravRHqbaHs+SbZSG10xpI="
   },
   "akonadi-calendar": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-calendar-24.12.1.tar.xz",
-    "hash": "sha256-GYrF0DxMuIZMFQDYMbtGoobJfX2U8qeP26EbQh1Xbas="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-calendar-24.12.2.tar.xz",
+    "hash": "sha256-WPmeJ4grprBacSw6+bgDWa9SMvdFiMQ6BeQNlt3fQNw="
   },
   "akonadi-calendar-tools": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-calendar-tools-24.12.1.tar.xz",
-    "hash": "sha256-sat2ObRJKwQzme6EtS5QQqX7hhY+ssQw9vn6HY19Udo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-calendar-tools-24.12.2.tar.xz",
+    "hash": "sha256-DJOume9dtb8Qv9+h5oQDnkPk8J2qO6JTM7Vdj2C+XZQ="
   },
   "akonadiconsole": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadiconsole-24.12.1.tar.xz",
-    "hash": "sha256-9Rpm1k15Bqwj+6/sGIQ/5evnbaM0wyrkcNBDJbYD5MY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadiconsole-24.12.2.tar.xz",
+    "hash": "sha256-9k+Dwe0GydbmYse5+ClKOPRHRMwgGAM9jXhwPnS3xpM="
   },
   "akonadi-contacts": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-contacts-24.12.1.tar.xz",
-    "hash": "sha256-Ux9SSGX7XdzJLgXfNtnXOVogwCpSdgTBMabmzBP2Pug="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-contacts-24.12.2.tar.xz",
+    "hash": "sha256-Sj2Dp8L+YTlFQOu2iRu/Vkkx40NTydowyr2AKGGIpgI="
   },
   "akonadi-import-wizard": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-import-wizard-24.12.1.tar.xz",
-    "hash": "sha256-jfgFncq1hdcpN31le3n4r2Jk5s5AjK4kOMuwHnyXYr8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-import-wizard-24.12.2.tar.xz",
+    "hash": "sha256-cyxeBiKF1nw5IFVbuW1Egwm3xIgMikf4JwY47eeWxOY="
   },
   "akonadi-mime": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-mime-24.12.1.tar.xz",
-    "hash": "sha256-pUFHS06tKtFbFA9/TYMmVj7uD4tCr0QQcbEro/TXbX8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-mime-24.12.2.tar.xz",
+    "hash": "sha256-O13gvRuu8b7BUdhEDgcWtOQBfEC3/N6RmX+ITVY1tzs="
   },
   "akonadi-search": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akonadi-search-24.12.1.tar.xz",
-    "hash": "sha256-vpTtjBvcjAWIxBBJKf6a7QTtd/H6fuUxWlT4P/Socg4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akonadi-search-24.12.2.tar.xz",
+    "hash": "sha256-Tbdq+PPqUcFcRQRMqKn1bMNWYM0y6y+9vtiPSxwZwDg="
   },
   "akregator": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/akregator-24.12.1.tar.xz",
-    "hash": "sha256-EJqXaYq11WGr8NeSU6s83tjSR9+uBVyJvXV+X2b4NT4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/akregator-24.12.2.tar.xz",
+    "hash": "sha256-U1fCU6IwrtIOMQHMknLTj/pBk6geMHzqUbcKnIa5Dhg="
   },
   "alligator": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/alligator-24.12.1.tar.xz",
-    "hash": "sha256-Kj4MPQgZAZOIrr3bzFTLwFOkNU9/gzYhvpyLJp2M8pU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/alligator-24.12.2.tar.xz",
+    "hash": "sha256-V5NDHcsnVTmun2s2CvvsTZGOmGUcrWfHD5tcYESqqOE="
   },
   "analitza": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/analitza-24.12.1.tar.xz",
-    "hash": "sha256-wWxNyvIpR9WYu7RHYEa1TyqXe1aCm2nmImMX3+f3J4w="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/analitza-24.12.2.tar.xz",
+    "hash": "sha256-ZgRVNu6vJMrXEZy0vFki6ggcnza2NgKt+MoDp0j0xDg="
   },
   "angelfish": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/angelfish-24.12.1.tar.xz",
-    "hash": "sha256-cuYpv6jrnnPw7JRLLyoq9jkzJj2iUewxuYrsAmXSMDc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/angelfish-24.12.2.tar.xz",
+    "hash": "sha256-Jn80ZLWzACXxIv4FWa6WNdFd7ZzmThVqoSPl9gGTOIU="
   },
   "arianna": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/arianna-24.12.1.tar.xz",
-    "hash": "sha256-TBgxnKPDmxqTUR5Mkx3I8YyOI2YVrgoy+DBVpOvj62Y="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/arianna-24.12.2.tar.xz",
+    "hash": "sha256-tKxRt6MN64+aQLScPQspAsCgFxC+2yJRgAbJyDtW6wE="
   },
   "ark": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ark-24.12.1.tar.xz",
-    "hash": "sha256-yuafpyZEgKbHY6QAcDrD85trvr+hZsnRu7tJHeWZJrk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ark-24.12.2.tar.xz",
+    "hash": "sha256-ra16r1lPpV5feaYN0aMFF0rb2LbVgnYa6wi8vUtBPKA="
   },
   "artikulate": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/artikulate-24.12.1.tar.xz",
-    "hash": "sha256-PAiIdNOdUZj2TrswMBNdxdd9PS688DvxsRoRUKKwWKg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/artikulate-24.12.2.tar.xz",
+    "hash": "sha256-bLkeYpiEIBN4jxL8EksNEiII8GFDI2FwzS54ZjfUO/Q="
   },
   "audex": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/audex-24.12.1.tar.xz",
-    "hash": "sha256-nClZY4DoGnAkFNqq5AmtGGSq6zl6p/zWYtS7amPQmSw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/audex-24.12.2.tar.xz",
+    "hash": "sha256-wae/S0xw5wIWp7PC9/s333dJRH8P2ghCJflW3TXBksM="
   },
   "audiocd-kio": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/audiocd-kio-24.12.1.tar.xz",
-    "hash": "sha256-er0bwn3bGjNlPI9cC7Me/hFlgPSMCy/5YKrNSq2QepA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/audiocd-kio-24.12.2.tar.xz",
+    "hash": "sha256-hiqy5xsT5ssWZzC7v8WDQCopbTFe0ixo/ignCodC2Vo="
   },
   "audiotube": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/audiotube-24.12.1.tar.xz",
-    "hash": "sha256-U4YtgJ2kwT8hmeSnV19qX4Y7Yl1bwVufuiRm+Fynwyc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/audiotube-24.12.2.tar.xz",
+    "hash": "sha256-zn34ctq0YFzobNOdOfJh1sDilxa3kVHOv5Gc2VnAtG0="
   },
   "baloo-widgets": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/baloo-widgets-24.12.1.tar.xz",
-    "hash": "sha256-HNcak5ff1fLW5HcogxdQ3etx5Y8H2DRVfOMFagk0ppc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/baloo-widgets-24.12.2.tar.xz",
+    "hash": "sha256-9ojkZpqzCYEjaiOD21eHqYh/csh1Nq+zEF439YjGtbE="
   },
   "blinken": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/blinken-24.12.1.tar.xz",
-    "hash": "sha256-0z7fn4E77eAuK+06QOvRyL7M3jDt0/pCizzJ7u5EzlQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/blinken-24.12.2.tar.xz",
+    "hash": "sha256-1OZDtZ018dx8j9CY4P/kZqVmnbEpvF9l/h9mCQl5f6g="
   },
   "bomber": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/bomber-24.12.1.tar.xz",
-    "hash": "sha256-2VX/GcyQJdjDa0+FRDLSeq+RJZkGA5LcbHKzUhpMcGE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/bomber-24.12.2.tar.xz",
+    "hash": "sha256-GnaYctJ/VPul7bkBucLORBlPbjXdiSFCvmB8Q0yWHLY="
   },
   "bovo": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/bovo-24.12.1.tar.xz",
-    "hash": "sha256-V75X6RCfLbQ4XF+xTknr4Bh7Xu0GzE4qK/U9R3Znq68="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/bovo-24.12.2.tar.xz",
+    "hash": "sha256-ccbws6rnU9p9JUz6XQEXMNDlfKGRobHWRRvpKGwQSNE="
   },
   "calendarsupport": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/calendarsupport-24.12.1.tar.xz",
-    "hash": "sha256-/3wlLrAOvynz462D7DN4X4fZs8MKtbl8Qs6qbB/2/XY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/calendarsupport-24.12.2.tar.xz",
+    "hash": "sha256-EbnfaHSa2I+ycgJlxARMMaDuIk6L6lSsMqKprENMy2A="
   },
   "calindori": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/calindori-24.12.1.tar.xz",
-    "hash": "sha256-a6rFnzIBK8lm8TxVlB5QCwS4VW6ewDTXYgxu3pde6es="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/calindori-24.12.2.tar.xz",
+    "hash": "sha256-JP3B5ryk7BS3CKn5lSBnqSHXfn1Ny1X9zHBwuKUNmeo="
   },
   "calligra": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/calligra-24.12.1.tar.xz",
-    "hash": "sha256-/3kzE9qi4Opi16qScRvv8hpoSb/3l4DFUXel5LA2RFI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/calligra-24.12.2.tar.xz",
+    "hash": "sha256-XRjWt5vy7eFwyV3xrJB/M37eJCJ8SCIOnlHdNPoSmsM="
   },
   "cantor": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/cantor-24.12.1.tar.xz",
-    "hash": "sha256-BrLWfjcEbIMt50HtAFV8SrE8hzIj9t84GKWvRyHnkGU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/cantor-24.12.2.tar.xz",
+    "hash": "sha256-PtMlGPpW5O43Eq/lurpDPrRMrbSq0hKEU3y3c9MjjNM="
   },
   "cervisia": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/cervisia-24.12.1.tar.xz",
-    "hash": "sha256-SkFTorfvSVVDju3Jiq9aTdfbDpt2qpiUDKLUFfgPDak="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/cervisia-24.12.2.tar.xz",
+    "hash": "sha256-pASQvjTHyZ+zLxEwvkxGZs1AglRZFjNZA7dTSfLCsZU="
   },
   "colord-kde": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/colord-kde-24.12.1.tar.xz",
-    "hash": "sha256-jld/kAQeKAKBDSPWeDURSWLOWUx+F+nA0Wtmy7Hzbdk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/colord-kde-24.12.2.tar.xz",
+    "hash": "sha256-N6Nc4emyW9WvyS3mfJo3U7Js0pRgPay5OTDRKQeag4g="
   },
   "dolphin": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/dolphin-24.12.1.tar.xz",
-    "hash": "sha256-SBwKqiGGNU4JElYzLfGxxcoUvsi1m8jB51tpNIMKhmM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/dolphin-24.12.2.tar.xz",
+    "hash": "sha256-McWw7h66kCGsPNsKyfCAoJ6EtMcAeqaLME4T+ZSHs3c="
   },
   "dolphin-plugins": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/dolphin-plugins-24.12.1.tar.xz",
-    "hash": "sha256-xBZLNiWK0Fi/2qNikaHO/y7YYyCYraWO2jrOYHp0TzA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/dolphin-plugins-24.12.2.tar.xz",
+    "hash": "sha256-4ViT+5z2aGtoC+PhatDbe7baplBYEQaCYsEjLZpM6+Q="
   },
   "dragon": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/dragon-24.12.1.tar.xz",
-    "hash": "sha256-Ci3pFEIbTSaOE3zavm7mRwy1K4C/++6dHiNVJGBtsw8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/dragon-24.12.2.tar.xz",
+    "hash": "sha256-N9SAiZxfpxnbyV+V1sGkxXUMUvY2QYKbMCH0adb3lzM="
   },
   "elisa": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/elisa-24.12.1.tar.xz",
-    "hash": "sha256-RY85RLiijVxg6Xl3DHHCH+yWNOgUwxI9ilriE2Wwwik="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/elisa-24.12.2.tar.xz",
+    "hash": "sha256-iqu3kFuHXfQ+RSuDmsrZMKyUeJYWdH6E3ZiBRJJB7Lg="
   },
   "eventviews": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/eventviews-24.12.1.tar.xz",
-    "hash": "sha256-ODvUxYwbI7Yatv6kl9ZGtEEYjTr7GZsLcGPGr+uZwoU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/eventviews-24.12.2.tar.xz",
+    "hash": "sha256-BMWqYl+0XwEVc5US6elbZ2Z4rYqUVwQRN/9FvfdPGkI="
   },
   "falkon": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/falkon-24.12.1.tar.xz",
-    "hash": "sha256-jVcJGLfrtA0ROzHm2ROuz7v4+Od0phwKIsoCVvaTFMI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/falkon-24.12.2.tar.xz",
+    "hash": "sha256-D5h1baO5K3Xa6yEz7gDI4lL5L4sBEvvwciZutpFgW+g="
   },
   "ffmpegthumbs": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ffmpegthumbs-24.12.1.tar.xz",
-    "hash": "sha256-qJE8B/oukw2lS4NJMer/xJoA8f0+9KlJ4HiI5C7KnxA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ffmpegthumbs-24.12.2.tar.xz",
+    "hash": "sha256-6/e/wu3MEaIj+1vIryxYsWZ6Aq8Bjvb4mNOD4Ry6lA4="
   },
   "filelight": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/filelight-24.12.1.tar.xz",
-    "hash": "sha256-iBfAFUdgeKpgWFQmgekJKQcLlrlxtfYHDS9nl1g7nW8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/filelight-24.12.2.tar.xz",
+    "hash": "sha256-iiCoPkphtxxIWFRyCNIWhyxxFA2AcCjFsO6/I6ShIIA="
   },
   "francis": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/francis-24.12.1.tar.xz",
-    "hash": "sha256-oplg6h+teKW2euIdNtLncXWZN4u4wiPX5FqKUIpzM34="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/francis-24.12.2.tar.xz",
+    "hash": "sha256-W7GeSmWnzzz36czQ/E8pk4gsknuWGoJi7OeqpH75Zis="
   },
   "ghostwriter": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ghostwriter-24.12.1.tar.xz",
-    "hash": "sha256-P/ck8plZ1U0SfVusDe4E+OtJf250pIbbbZwBY9Kl+hI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ghostwriter-24.12.2.tar.xz",
+    "hash": "sha256-Mi/Y8Ibfd4sUDMmtDkyaVh3RBaibTH0UoCkw1YBalco="
   },
   "granatier": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/granatier-24.12.1.tar.xz",
-    "hash": "sha256-JeW2WncuNTLFW2gObodyUYxv0vbdOn0+iGSozkmDWog="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/granatier-24.12.2.tar.xz",
+    "hash": "sha256-wLYEW1zNogDtEa5MWr+o1+Iz8V5Nz70GYA1eGyL/vXk="
   },
   "grantlee-editor": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/grantlee-editor-24.12.1.tar.xz",
-    "hash": "sha256-lQkTV5Pa5eziCZRkC1i/eN1hP8Xw3GRJOQTgCSGWAk8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/grantlee-editor-24.12.2.tar.xz",
+    "hash": "sha256-RAHQDbXArs2srdH7bKQmvdzNHPQzCJSRX2nePnKzQzQ="
   },
   "grantleetheme": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/grantleetheme-24.12.1.tar.xz",
-    "hash": "sha256-j0lih6RdkgvPatAz3wAWVNybIL0G6zT9/xtt4vghrkY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/grantleetheme-24.12.2.tar.xz",
+    "hash": "sha256-WVwjMPjKI88ADhOnrmrnx84qXtQQzu/VBtAX7qHc1WM="
   },
   "gwenview": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/gwenview-24.12.1.tar.xz",
-    "hash": "sha256-KajSrO1GC3NaMQ/uIscX5lLBkpqI7pmbIc1IjrGeRSM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/gwenview-24.12.2.tar.xz",
+    "hash": "sha256-T07nNLPGGho04ofVa2yQIdmrSdceE1enFkNp9QmVhGM="
   },
   "incidenceeditor": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/incidenceeditor-24.12.1.tar.xz",
-    "hash": "sha256-icMCK2t6/Et5mU1A94BAnaUAd0O/7JH0lVAL3UBxdo4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/incidenceeditor-24.12.2.tar.xz",
+    "hash": "sha256-gdYnHj0LrjU6ioigZLT4TPeojFlW7Nj2sUAOMv/2poE="
   },
   "isoimagewriter": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/isoimagewriter-24.12.1.tar.xz",
-    "hash": "sha256-mmu8VFtdAHvgy6m0Ux4+CiI9HzTyIupvOAHB2+2AsY8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/isoimagewriter-24.12.2.tar.xz",
+    "hash": "sha256-ekXbtAI1eHyfwHp5TXZEodqcDwau1UBKQO3XWDopz7E="
   },
   "itinerary": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/itinerary-24.12.1.tar.xz",
-    "hash": "sha256-0QYR4rUM2W6DEN4VIAb+kzmxvGxfmAttmmZIEutkVjQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/itinerary-24.12.2.tar.xz",
+    "hash": "sha256-oTn/of3rmytHG2f8qJ992h18I0P9cN9CIOZPRWIvx80="
   },
   "juk": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/juk-24.12.1.tar.xz",
-    "hash": "sha256-Wo7BJIJK01kfsk3NG4alQoNXZliKCiW5TL+cRD67njo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/juk-24.12.2.tar.xz",
+    "hash": "sha256-fkD1AU4TVtTZCyhYvDfLDdRJAvI2p0ZPWcCWK+bYY+k="
   },
   "k3b": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/k3b-24.12.1.tar.xz",
-    "hash": "sha256-JsqaWxcpNDTVS/FPozP5DVty2Ec8VA2gEAYIDrQj4+o="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/k3b-24.12.2.tar.xz",
+    "hash": "sha256-LbROH7oiaXuiW4MsBXReZJ/29XEeOZnvx15C8GxiFX8="
   },
   "kaccounts-integration": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kaccounts-integration-24.12.1.tar.xz",
-    "hash": "sha256-xzTJi54HfzIOS6M9tLJsJ+Y88fTTbl9W4chhftCaKfg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kaccounts-integration-24.12.2.tar.xz",
+    "hash": "sha256-1FbzaIRYDlRH/tPyP4Xn0/rgJkz4UJPh6qYh6rZYgdg="
   },
   "kaccounts-providers": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kaccounts-providers-24.12.1.tar.xz",
-    "hash": "sha256-jBBusyNgIRbODHqxnq8ohsUp6GE1mfAVqLwyyux9Uck="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kaccounts-providers-24.12.2.tar.xz",
+    "hash": "sha256-lP4dyFn711Iz22JIwWa21aQOBURWrk2GX5etuLQrVQQ="
   },
   "kaddressbook": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kaddressbook-24.12.1.tar.xz",
-    "hash": "sha256-grXzXmjUG1hrT8JllFpImr1WR4SmYtwPq6qa1UuOxTc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kaddressbook-24.12.2.tar.xz",
+    "hash": "sha256-BXl7R7GfATUZ+6AXaLs1b9ZpEn94qHeoRQGWFinHZSE="
   },
   "kajongg": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kajongg-24.12.1.tar.xz",
-    "hash": "sha256-BG9PzMFmkH8nCImIp0+FZSDBzoDmCUB0an2twFEHQg4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kajongg-24.12.2.tar.xz",
+    "hash": "sha256-aA5UnfLyGA+Ka14TWxvA3kN0bk0qTRK3hX9si27MMkM="
   },
   "kalarm": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kalarm-24.12.1.tar.xz",
-    "hash": "sha256-BN/2iqsfJxE35kMx+bHEJHOipqh+6HyZS9QRU0rqcyY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kalarm-24.12.2.tar.xz",
+    "hash": "sha256-sNqXVkcQkaQ/f1Ies1MsvUmApsh8m8cYHZQulmt0NGo="
   },
   "kalgebra": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kalgebra-24.12.1.tar.xz",
-    "hash": "sha256-QBl06uJHa1+Ye63PmDLx359q8sM7uVB/1t6ywtqQiDM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kalgebra-24.12.2.tar.xz",
+    "hash": "sha256-FR+5ua0z98h09UkAwvbbbJUWi4y2WmSVMciyBge3Nrw="
   },
   "kalk": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kalk-24.12.1.tar.xz",
-    "hash": "sha256-8ykFDaMKNYFpKNkKm1BXQpibI3E6azfK3NyIZAHtwFw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kalk-24.12.2.tar.xz",
+    "hash": "sha256-bJeqnoBXmVPNfwnoMFteGWAVIjmyAKGBr1KeWsThRl4="
   },
   "kalm": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kalm-24.12.1.tar.xz",
-    "hash": "sha256-yIRwmCjmeQno/iOnMqk5bvZGUVrvGAUiEN8+JcMvaAg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kalm-24.12.2.tar.xz",
+    "hash": "sha256-OdY4QNq3GKeqossKOQM8+aYah0kA5hCtOssr+/w2z+s="
   },
   "kalzium": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kalzium-24.12.1.tar.xz",
-    "hash": "sha256-g02VgXDT8ZJk18QZJc4n+O/YedXstKlE2xtSAwuHsAk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kalzium-24.12.2.tar.xz",
+    "hash": "sha256-seoXyI/H46TjsDJVsU4fUccvEdI5UKYjmoQoBafq2Ig="
   },
   "kamera": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kamera-24.12.1.tar.xz",
-    "hash": "sha256-09Y043ry17M+LtMtaoEp2TnzhEOzxrx5X32+gVVjYQ4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kamera-24.12.2.tar.xz",
+    "hash": "sha256-Pdn4fTpGVxRGSHmqyUVCjokLnRRc6xHsoJUCa12b36o="
   },
   "kamoso": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kamoso-24.12.1.tar.xz",
-    "hash": "sha256-xPGHREVbW5ujD/CeCwBU0Ymb1a4y9Krq2O64IWQGKFw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kamoso-24.12.2.tar.xz",
+    "hash": "sha256-XaIwQ5+ZrFv5vKKD8hoYB679VnxAmrsclRJDqAHhxXo="
   },
   "kanagram": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kanagram-24.12.1.tar.xz",
-    "hash": "sha256-0t26akvhSOBa6gflM2XtjXFJ3eJfYc9g8ZqBUmjCN/s="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kanagram-24.12.2.tar.xz",
+    "hash": "sha256-8LF9XYlElZxDrlTNsrYaV0CZc8qlsfD1LBRqkuSRMw0="
   },
   "kapman": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kapman-24.12.1.tar.xz",
-    "hash": "sha256-2rBv7M3nItDree1b0BqeLw6AYpzSEY0Ngv/cvaT6II0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kapman-24.12.2.tar.xz",
+    "hash": "sha256-cejvIiVI7VKPC8xVekf+0durr3yy+UkZd+eRZOoaLkM="
   },
   "kapptemplate": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kapptemplate-24.12.1.tar.xz",
-    "hash": "sha256-WgViynR9/xTCFCLFZ7sqQyVBUiuF+5CQe6YC5BMoO/I="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kapptemplate-24.12.2.tar.xz",
+    "hash": "sha256-H6JoAiGOApxlb/rGmD794U8CtiQx4/IBaiZj58WNnA8="
   },
   "kasts": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kasts-24.12.1.tar.xz",
-    "hash": "sha256-GwTIHVqK28b4kSDg+vrxI8jX5nfIULo5Id5OZtOr8Aw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kasts-24.12.2.tar.xz",
+    "hash": "sha256-r+i7z5B8rqWSRIp8k73EYdX7KMPCR6VS+7u2nXr6Osk="
   },
   "kate": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kate-24.12.1.tar.xz",
-    "hash": "sha256-7EgwqKKt5F6akKIZ2OFlbkCNIpwgBd4Qnmml4noL+ro="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kate-24.12.2.tar.xz",
+    "hash": "sha256-XSYImTWU97pHjpoXByqTJBNOz4b1lPOd9IKjwRqX+I4="
   },
   "katomic": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/katomic-24.12.1.tar.xz",
-    "hash": "sha256-nhIJNZbB0+dVU3KeEEz2J2TZlA5+9K0dwrGBNKWTDv4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/katomic-24.12.2.tar.xz",
+    "hash": "sha256-tb64J6AtDVF0hXeERg7K4MXrafBAUabGr9bmi+tagIw="
   },
   "kbackup": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kbackup-24.12.1.tar.xz",
-    "hash": "sha256-MmTCSaalsWtMVmphsryk3ckp0+UnsSB24gEMUoUKPtI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kbackup-24.12.2.tar.xz",
+    "hash": "sha256-xf1mmmH9BifgymmhFj/SIp8dF0pvifOSlTiXRuldGrA="
   },
   "kblackbox": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kblackbox-24.12.1.tar.xz",
-    "hash": "sha256-b+Q0r1z6RBQ2TIdRFdCV+WghAVAuR2yTFan45qhq9Cc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kblackbox-24.12.2.tar.xz",
+    "hash": "sha256-5OdTNxiLxNYZ9hgrHuzM3xhkR3YpOxwQSJAQVVio2NE="
   },
   "kblocks": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kblocks-24.12.1.tar.xz",
-    "hash": "sha256-1jwAVlEGHw8Xsx4F25zepas+tGwdqr8wZVSKXCG0M1k="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kblocks-24.12.2.tar.xz",
+    "hash": "sha256-88GFQkKUtBA+Lz2ySc7hwi/4QpvGP7o8Blgkp85rrxc="
   },
   "kbounce": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kbounce-24.12.1.tar.xz",
-    "hash": "sha256-QDa6aDAnO7OVJailRTUZQ/1MbStAm6tGWTcHYep5Kmw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kbounce-24.12.2.tar.xz",
+    "hash": "sha256-70GvklHS3POo811IXexsbHg2n1laN5tqUjKCpeBMXEE="
   },
   "kbreakout": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kbreakout-24.12.1.tar.xz",
-    "hash": "sha256-Y39n9nAyS2olv+Eg3aENRF+hT8PEcpC4wPGWaydIwkw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kbreakout-24.12.2.tar.xz",
+    "hash": "sha256-BxSqybWZMgu9hxgvjBDEvSBTA2x1GS4A7OmIIoPYn1o="
   },
   "kbruch": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kbruch-24.12.1.tar.xz",
-    "hash": "sha256-U/oPItUkPpcZVCrSqNbg1NLDHW+1LS1UzffJMI6dSpk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kbruch-24.12.2.tar.xz",
+    "hash": "sha256-iy9Pf6OnnNVb1pdQidF5b4kUYFV8EE0r8dwVKchAm7w="
   },
   "kcachegrind": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcachegrind-24.12.1.tar.xz",
-    "hash": "sha256-04oQVtqrBSOVWDRkjJzn4uBFNrrWf097J1g06u8zYnI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcachegrind-24.12.2.tar.xz",
+    "hash": "sha256-Pclcbdy3xZv6iWPA+DnqNDvOdLkgnLN5Jz7ahc29hUg="
   },
   "kcalc": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcalc-24.12.1.tar.xz",
-    "hash": "sha256-9HQpa/IjktTrzO0JDAl53aXxqiBMbNpUC+pdUJvtSPk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcalc-24.12.2.tar.xz",
+    "hash": "sha256-Dng0wnJu0fsJ4e+/XRcWUgSmaJWJf7Egc0EHVwi2d/o="
   },
   "kcalutils": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcalutils-24.12.1.tar.xz",
-    "hash": "sha256-8yHuOlI+D8M66YnM82IW46C0zRegTHX4HnNQro1rBUc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcalutils-24.12.2.tar.xz",
+    "hash": "sha256-zipoVqI7YkcwSpUUbv4vAKDQTJigh34hChglYXI4ivY="
   },
   "kcharselect": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcharselect-24.12.1.tar.xz",
-    "hash": "sha256-lFisvQ3cX+HnQZacLhNMakLFFUzh2p/zBWVnkQq55nY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcharselect-24.12.2.tar.xz",
+    "hash": "sha256-eZvrTPk+cBWL4J+0UAbBU8Dmf5fu//7A0VKzF/bV6fU="
   },
   "kclock": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kclock-24.12.1.tar.xz",
-    "hash": "sha256-edLXJdEh5s6jb9CUuoUIIry0de5CCOb3Fr+bKaderLs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kclock-24.12.2.tar.xz",
+    "hash": "sha256-Cuzw0z2X4/5vaViNvi8qdxI3ByQYoAyKg8F1X8R6KkU="
   },
   "kcolorchooser": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcolorchooser-24.12.1.tar.xz",
-    "hash": "sha256-dAjzRQP0L6hiAzWomJHsBd7V7mzhoPLydCMLgjH/fJ8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcolorchooser-24.12.2.tar.xz",
+    "hash": "sha256-0L/sf0+KQXKuM0gwe9cgOA5b91UEl/UKb6lFOcpV1Og="
   },
   "kcron": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kcron-24.12.1.tar.xz",
-    "hash": "sha256-jb0gpb13iCawIY2zCfulH0DSe1+HCQv+lk8g3TDJNuU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kcron-24.12.2.tar.xz",
+    "hash": "sha256-BMlJERFpXwgcwVJAF9UQpS9SKA4f7RcSdHT8p03NRJI="
   },
   "kdebugsettings": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdebugsettings-24.12.1.tar.xz",
-    "hash": "sha256-dsHdHQainpo5KZ4tJ3jANb8PXqBQZaQ6slDro8jPKnU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdebugsettings-24.12.2.tar.xz",
+    "hash": "sha256-H30T12HM2o5gF37vP48U4qF0LoTCgLKkDbAPKFpsGZo="
   },
   "kdeconnect-kde": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdeconnect-kde-24.12.1.tar.xz",
-    "hash": "sha256-3yoa0Ub/L7NOc10UHUzeV07KQ80Pen6rJZyHA+Aq1iw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdeconnect-kde-24.12.2.tar.xz",
+    "hash": "sha256-rinZForybrC1KE/+FAJelxV04/iRw2/7J0MfotPvR/8="
   },
   "kde-dev-scripts": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kde-dev-scripts-24.12.1.tar.xz",
-    "hash": "sha256-nkOeIrr1d0IVnccLgHOrJrg2TfDbZSpWtaVET2P1F70="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-dev-scripts-24.12.2.tar.xz",
+    "hash": "sha256-uULkQfYyzLbFLmgPdNlbvHuUIhy50X5ovMjtSQJ0adQ="
   },
   "kde-dev-utils": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kde-dev-utils-24.12.1.tar.xz",
-    "hash": "sha256-/fPaD0N/rW5lThfDUWss7OYLv//BOtx2f6d4VoAvvt0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-dev-utils-24.12.2.tar.xz",
+    "hash": "sha256-3HVXC5S1KIZnLRue2sEJ2AzXYjLgFM1bb3a3FR5jSQg="
   },
   "kdeedu-data": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdeedu-data-24.12.1.tar.xz",
-    "hash": "sha256-hlMWwBIPgFfvBIAUS1NiGZOPUnUAWQNXXSTxVWxFRGg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdeedu-data-24.12.2.tar.xz",
+    "hash": "sha256-2pPKBhGFgRN6QiM6TflgahW/iKwaj4x2H7VDz1iKIwc="
   },
   "kdegraphics-mobipocket": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdegraphics-mobipocket-24.12.1.tar.xz",
-    "hash": "sha256-du8FCvgWnxrZMlsKNYxL9YEtb7hYrDU48XOzosOo6mY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdegraphics-mobipocket-24.12.2.tar.xz",
+    "hash": "sha256-6p37xpuvXr6MSCNEvczJgKvMvLOXlx2yHReJIiVau0Y="
   },
   "kdegraphics-thumbnailers": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdegraphics-thumbnailers-24.12.1.tar.xz",
-    "hash": "sha256-rSCMGv7nq+p2dF+pJO51edtH21i81zbH7TQbSknuUtM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdegraphics-thumbnailers-24.12.2.tar.xz",
+    "hash": "sha256-KVscZLqZO12kjQsYziBNR/O2UKMl0lfv5N6OyLyFUJk="
   },
   "kde-inotify-survey": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kde-inotify-survey-24.12.1.tar.xz",
-    "hash": "sha256-PGiUEOmsE0MAMV+oGVt8EDn96T2Bo5oNwb3Yp6p6MD0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kde-inotify-survey-24.12.2.tar.xz",
+    "hash": "sha256-OTPlNj7y5fEY2IWJBdXFNX16YvieHxVJuejYtfUsjX0="
   },
   "kdenetwork-filesharing": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdenetwork-filesharing-24.12.1.tar.xz",
-    "hash": "sha256-QRzPGvr7+s6ZvNrb+ewizs+jouwKH1uGLP6c+veGGOY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdenetwork-filesharing-24.12.2.tar.xz",
+    "hash": "sha256-x6Q3WX58U4D71+hcKLLQvi8AcApgYiXlr4Yimsmf3cU="
   },
   "kdenlive": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdenlive-24.12.1.tar.xz",
-    "hash": "sha256-bRNFRioa2acl2/mrQrizQO6vyEN9nA9SrF66z9/ZuLI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdenlive-24.12.2.tar.xz",
+    "hash": "sha256-N74Y3jWD/aM/skbzEvWk4lweZK5tdGZoJEJS4gM+9Ik="
   },
   "kdepim-addons": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdepim-addons-24.12.1.tar.xz",
-    "hash": "sha256-Rjnix89tv2OtFTMAQkFRSrq35Stg4BK5aVoFHMhdofI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdepim-addons-24.12.2.tar.xz",
+    "hash": "sha256-4hivE+p27Ab7ckg68PLtOYZZWiPb7vdvFenQDLXjOPk="
   },
   "kdepim-runtime": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdepim-runtime-24.12.1.tar.xz",
-    "hash": "sha256-ERniXW2mvyRxBjOYB8Rko4IVHohK2XLe9DfRf7pt/Fg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdepim-runtime-24.12.2.tar.xz",
+    "hash": "sha256-8QZZsELkrc/krKIG8+59XW8gPvYMSNKUoRm3ntMHXgc="
   },
   "kdesdk-kio": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdesdk-kio-24.12.1.tar.xz",
-    "hash": "sha256-WQ2ZuIYeRbVcmc/3OHZhOoI113KPB2sQw72ErGKNsHg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdesdk-kio-24.12.2.tar.xz",
+    "hash": "sha256-FfMgXeBZazUhy89Y2BIr0JCKegNPnRVAoog6AkS7uPs="
   },
   "kdesdk-thumbnailers": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdesdk-thumbnailers-24.12.1.tar.xz",
-    "hash": "sha256-yKXCAAVXS53POo+Fm1ikWqreGe/nliZ6dRRwaj3QyoA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdesdk-thumbnailers-24.12.2.tar.xz",
+    "hash": "sha256-vcs7gr/GbHfisYZA2rETqncZkg5fCCQ2fOpVkrq+Lzo="
   },
   "kdevelop": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdevelop-24.12.1.tar.xz",
-    "hash": "sha256-6Qt1XS6FS1QhSCbOfqpiDTBJtoukaYZW3w83phg44Z0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdevelop-24.12.2.tar.xz",
+    "hash": "sha256-95aWszep4c0A91DaBxFOttuSjBqznZEE4MnoBnT13Ow="
   },
   "kdev-php": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdev-php-24.12.1.tar.xz",
-    "hash": "sha256-snWNF+sbT9I7nhE8C98KTyylV+8woVTZFEv1Z9tl3jw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdev-php-24.12.2.tar.xz",
+    "hash": "sha256-LcNV2If/I06mzVJckvcxUhlBdu1oTv8s0H/4K0gFfbo="
   },
   "kdev-python": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdev-python-24.12.1.tar.xz",
-    "hash": "sha256-3uiekB/O6VCQJ3aD9PSR1F3n1S1yJxG1iiBLq2LmlV0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdev-python-24.12.2.tar.xz",
+    "hash": "sha256-FKCmba6BSOPYC49875Tz/tKHH430ekA8unHF0IKPE6g="
   },
   "kdf": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdf-24.12.1.tar.xz",
-    "hash": "sha256-W6JR35uYHp9mSfMXZX5uf8w+l/fOGz7KdLB1bUlMH2s="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdf-24.12.2.tar.xz",
+    "hash": "sha256-IVxG36lCXkqu/4g9IMXRbp266VoFn6feegMiFLlaJA0="
   },
   "kdialog": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdialog-24.12.1.tar.xz",
-    "hash": "sha256-AdVBICsslPi+krq0Z/i5YkMM0y/BuNZNASLN0LvTpLc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdialog-24.12.2.tar.xz",
+    "hash": "sha256-F8D4cucWC6cSgVNSdrDdThmICJe+cPVqRc83fD+imXo="
   },
   "kdiamond": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kdiamond-24.12.1.tar.xz",
-    "hash": "sha256-J6sVFEfwts0xn5momSugWHoYwg2VB25mx8GOe4SJzpM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kdiamond-24.12.2.tar.xz",
+    "hash": "sha256-uL4NyqaHxxSS5uccCtiAmZHX/eyivi013ira4f6RP+Y="
   },
   "keditbookmarks": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/keditbookmarks-24.12.1.tar.xz",
-    "hash": "sha256-T0KBfM2qvTrPr7fG2N/8faQ4KmCAyKFYYOLcHiNYI04="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/keditbookmarks-24.12.2.tar.xz",
+    "hash": "sha256-x4jIrCTezQpjcOYIX75LK1AgZn29rM3R13I3s4z5rz4="
   },
   "keysmith": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/keysmith-24.12.1.tar.xz",
-    "hash": "sha256-KTS7hsBMsqi8u17e4Tf3YpUSwOkSEwL+OhdhSaLucek="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/keysmith-24.12.2.tar.xz",
+    "hash": "sha256-lvWaflMPoj8gTfO/txbRjO+DjvoUye1X5aXsavd6BmI="
   },
   "kfind": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kfind-24.12.1.tar.xz",
-    "hash": "sha256-KAWvAtAutFjX837pRKsY+eYbo7MY9/K+XkLu0+dpqXo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kfind-24.12.2.tar.xz",
+    "hash": "sha256-9c9wTjWjcv9BqEVZOzRs9D3nyo9DfVuxkuyWM1IIhA8="
   },
   "kfourinline": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kfourinline-24.12.1.tar.xz",
-    "hash": "sha256-gpSbmGB53Ybc1d47i2+Z0bbiFB5ezL9f+xJxBNiyWko="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kfourinline-24.12.2.tar.xz",
+    "hash": "sha256-3F9jiu1ETOe9MaEFJAmuuI5oI2ezrIGQXg+rcSpxPII="
   },
   "kgeography": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kgeography-24.12.1.tar.xz",
-    "hash": "sha256-mPxYQtOjJa2NHquGyuYHX9HtQuTKkrjUg4JZl60orbU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kgeography-24.12.2.tar.xz",
+    "hash": "sha256-+CDHSrwy1XzrD04wHWZRMRYUaVh2HPou9Hof8YBIo+I="
   },
   "kget": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kget-24.12.1.tar.xz",
-    "hash": "sha256-duiY98ys7ndigwTivQkpgHDXh7jmwMwXaXwx1mr+R14="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kget-24.12.2.tar.xz",
+    "hash": "sha256-/3YKN5tl6f341Dvgr107YhsMBESsgPDIj1deDnO9LUM="
   },
   "kgoldrunner": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kgoldrunner-24.12.1.tar.xz",
-    "hash": "sha256-59xGa10hoQjK2NB6UMIYeXpGYJmK9aF6/LRh+2W9zig="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kgoldrunner-24.12.2.tar.xz",
+    "hash": "sha256-GxmIPsWGqpEm2CFsO2fDNs6irr1lNybklbIVD5Tlwcw="
   },
   "kgpg": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kgpg-24.12.1.tar.xz",
-    "hash": "sha256-S9pDNcvR4a2t7Z/ngaYkilf9r8KviXBTdApUKVLFhmc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kgpg-24.12.2.tar.xz",
+    "hash": "sha256-SNSPGcFslYe5uQ3y6AHQelhHsrk8nmOVreziWswsYcE="
   },
   "kgraphviewer": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kgraphviewer-24.12.1.tar.xz",
-    "hash": "sha256-9pNBMf6keWEp3l/yTpzECajBLlwM5/QBzku0ypaLbV0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kgraphviewer-24.12.2.tar.xz",
+    "hash": "sha256-ZLL7cf4T71rbngVbhUrEsWmaOu9nJldtxptz2f7h/wo="
   },
   "khangman": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/khangman-24.12.1.tar.xz",
-    "hash": "sha256-rk7ggg0xMxM3FWO6tCp0vAoaZ8EpCAAXbSf3FUAwlp0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/khangman-24.12.2.tar.xz",
+    "hash": "sha256-qr/oon1XlAqJ1zBj5LDJBPya0UlD6vZ2ZL5C9YqhqrI="
   },
   "khealthcertificate": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/khealthcertificate-24.12.1.tar.xz",
-    "hash": "sha256-deb3w7yiqSLbfx1c7FhUJly9y3Ko/mESKji96x7AtO8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/khealthcertificate-24.12.2.tar.xz",
+    "hash": "sha256-cHvBMgOaSwST1ojyNUGz9+yuvmnWIb9CQjGwZV58LcI="
   },
   "khelpcenter": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/khelpcenter-24.12.1.tar.xz",
-    "hash": "sha256-kDW1BQBwlELZUoYfC22KtBFu/jqyjt/w17wQqz8te1k="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/khelpcenter-24.12.2.tar.xz",
+    "hash": "sha256-8t3XyZ5+OE8/hGJ3zJ8ZamiCuHwOPQwIDu0yYtT8Wec="
   },
   "kidentitymanagement": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kidentitymanagement-24.12.1.tar.xz",
-    "hash": "sha256-Lo7GM3pbHEqUiVrE0zYImnUi5X5Qmqk/kZEh34u+3uM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kidentitymanagement-24.12.2.tar.xz",
+    "hash": "sha256-tqEPLGUNtLqZxaKnhvtCE3ASUBJqqFPckJyBzzfA8h4="
   },
   "kig": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kig-24.12.1.tar.xz",
-    "hash": "sha256-+2UYQSPI0FSqfUsnDb/GFyz3Cy2aeKA+sYHo+EDPRU4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kig-24.12.2.tar.xz",
+    "hash": "sha256-2Ag9r0itxMgWrUTPNNtR4ItBr+je5b4EJffmZ7RapZY="
   },
   "kigo": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kigo-24.12.1.tar.xz",
-    "hash": "sha256-IkeESciPb4lkY5zOuS8q3rQZI6bdyCOgsiX8Q1rziUU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kigo-24.12.2.tar.xz",
+    "hash": "sha256-QI7Ucz4DR12D6ODbomzvg/SRr5AGy4UxC46fCSP3RME="
   },
   "killbots": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/killbots-24.12.1.tar.xz",
-    "hash": "sha256-zeyMymt/q0ycU6khlCqAF/OChRpQLLxGp1nRGcKQVH4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/killbots-24.12.2.tar.xz",
+    "hash": "sha256-rd4Ub03czOsL6ueAdsCD0w6Geu32O0zFwR3HJbq/WIw="
   },
   "kimagemapeditor": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kimagemapeditor-24.12.1.tar.xz",
-    "hash": "sha256-A5mwMtyrjoUudlaHsIlUGSlrE6eoWh7jgYICp1YA2O0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kimagemapeditor-24.12.2.tar.xz",
+    "hash": "sha256-mwdVhLGynNIk9pfoZE0M2fh07dNk2PLslHDViQRh0G8="
   },
   "kimap": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kimap-24.12.1.tar.xz",
-    "hash": "sha256-sL1TTPFzZg/UrWKy1Y/tTmjWQK629gLoouA4RapTC2c="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kimap-24.12.2.tar.xz",
+    "hash": "sha256-lN1AcqAab4BPN0gr0cH3iyuiBZr57E9blo/7qffocbA="
   },
   "kio-admin": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kio-admin-24.12.1.tar.xz",
-    "hash": "sha256-GMqd2Uwp3SxUglIvitED9KKIMNVtSwaa4T8fHiO6MVc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-admin-24.12.2.tar.xz",
+    "hash": "sha256-QgXpysmxHZeH/ggZFuGh2vuZ+4s9aAIOPk3FfKthWwU="
   },
   "kio-extras": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kio-extras-24.12.1.tar.xz",
-    "hash": "sha256-qSvLbEuICkD4bKCNoynzTnh702CzfHZMlU/5S3qV2sY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-extras-24.12.2.tar.xz",
+    "hash": "sha256-csMHJjQipZuxpJdqB7eLfP7rf/+GbsttFujj0dYcWPQ="
   },
   "kio-gdrive": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kio-gdrive-24.12.1.tar.xz",
-    "hash": "sha256-t+NjovRdqKcgMSM1YnIw3BSJsUdnOsddHGfkKknHxVU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-gdrive-24.12.2.tar.xz",
+    "hash": "sha256-CDggZFgPPXiQ0l+U0vAXH9KvxZQJFMKrWRoN5tBvO2I="
   },
   "kio-zeroconf": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kio-zeroconf-24.12.1.tar.xz",
-    "hash": "sha256-tCsBwY5q3DJ99MPoeJHcrSZT6W5NS6j56XF5S34M9tk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kio-zeroconf-24.12.2.tar.xz",
+    "hash": "sha256-0P93ZsW64IBnySvTyFPo83qwSdgth69DPVbvuQVCvAw="
   },
   "kirigami-gallery": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kirigami-gallery-24.12.1.tar.xz",
-    "hash": "sha256-dqDqh46hFSnBKtclS9YSdPw0TYVP1s9zdAP2SfIJEkw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kirigami-gallery-24.12.2.tar.xz",
+    "hash": "sha256-CvijoAdx2xxXx8DxDUbf0AhePStIieJpg2YFWfZEy4w="
   },
   "kiriki": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kiriki-24.12.1.tar.xz",
-    "hash": "sha256-raYEiKyBKP8WypgA5w1RW2GmHgVUyXt7F8/xQAEIaX0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kiriki-24.12.2.tar.xz",
+    "hash": "sha256-lvTNNYwbFE69EBKJ+v2MiD0w71jRP9dlixRQNIVgRlU="
   },
   "kiten": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kiten-24.12.1.tar.xz",
-    "hash": "sha256-UYAIROzdhx6qg+kGueqT1TXRhScK0cCugI71XC1rhmA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kiten-24.12.2.tar.xz",
+    "hash": "sha256-gm0yCFUDu384Tr1ZC6QVisvJmicb7+roGOcT3eHBNSg="
   },
   "kitinerary": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kitinerary-24.12.1.tar.xz",
-    "hash": "sha256-6mwWqEaE1pCxzKq9jf7pv+j3RJJdtYti4bXc6RyEubs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kitinerary-24.12.2.tar.xz",
+    "hash": "sha256-G9wLGGd2NOrULi+1ic2Ds9ugUicw0maLB6OEeQbMQb8="
   },
   "kjournald": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kjournald-24.12.1.tar.xz",
-    "hash": "sha256-2Uh0xHYI/p1C2Qp+OkSAMG1/mOPnRepxhlLRPj0YPrw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kjournald-24.12.2.tar.xz",
+    "hash": "sha256-nS3CnyrsP/zNIPM0hJMtZDfWie/BCf3FbO/eiLadxNE="
   },
   "kjumpingcube": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kjumpingcube-24.12.1.tar.xz",
-    "hash": "sha256-BvVf3gW0SXarGWHoy7P3+xHIoAhc9GZgKLipYIglIwQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kjumpingcube-24.12.2.tar.xz",
+    "hash": "sha256-mjG07UY5dPbECesfJCaR5DbIoEucDxJwSAioPfkUtBI="
   },
   "kldap": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kldap-24.12.1.tar.xz",
-    "hash": "sha256-fkNlK1zK/tBVLVNixa+iodReuBAHbSc6NRkl5Fzs248="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kldap-24.12.2.tar.xz",
+    "hash": "sha256-bV5Dw3VQNKjS6CVmB4w95dBP09Fb85aQnFj74dC8Bdo="
   },
   "kleopatra": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kleopatra-24.12.1.tar.xz",
-    "hash": "sha256-uHi/SzZuqhrUfsXq4dXN+FJarUSCrQ5FBlkXIhUQ1wk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kleopatra-24.12.2.tar.xz",
+    "hash": "sha256-s0msfeNDdnkX6c7cwqbMMjt4cVRCDYq3uV7uRQshIlE="
   },
   "klettres": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/klettres-24.12.1.tar.xz",
-    "hash": "sha256-J+/UqjRdJoJlZJPFmmMsrL4+/OO+EEPo6wevV9GdncI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/klettres-24.12.2.tar.xz",
+    "hash": "sha256-fzLk0qv/V2o94KKIuxrfW2EjKSGwK4fibYRihtTq6yg="
   },
   "klickety": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/klickety-24.12.1.tar.xz",
-    "hash": "sha256-8Z1OwVhgdE4HduHNvLUXMcxVo+NMd+jrXMsSyZMklXk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/klickety-24.12.2.tar.xz",
+    "hash": "sha256-9g8fuLqWljlhpOj3GAcjmSLJ2VIh70fh7Lyhn+W6ZNI="
   },
   "klines": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/klines-24.12.1.tar.xz",
-    "hash": "sha256-gr2AeB4lCkk8gZVhEBNtix4wcD5Ggutb876kT/f4KzM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/klines-24.12.2.tar.xz",
+    "hash": "sha256-eAxYTmtK5Rr+mT0dSvVALZDqR/YNrQbybHMlhuG9FXM="
   },
   "kmag": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmag-24.12.1.tar.xz",
-    "hash": "sha256-+IwwMYosq35uzdgzKPNWYYFwNdGTat3QZVsRfCVHrVg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmag-24.12.2.tar.xz",
+    "hash": "sha256-nfvSDHB09sZrqT3BoSGg537E1ceIFjf1d5lRJBLqSGE="
   },
   "kmahjongg": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmahjongg-24.12.1.tar.xz",
-    "hash": "sha256-3O9pcD3IejyhGPYFNySF9e/P6iuufPGzYihxlw85ThE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmahjongg-24.12.2.tar.xz",
+    "hash": "sha256-iqW0VBa5gzKfeVmSVxFIOA6+GaY6dMBdfJ/x+mrVhwg="
   },
   "kmail": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmail-24.12.1.tar.xz",
-    "hash": "sha256-dgha89rT4ryk+D5an3sfbeI8UXsIzXVy91wCTld8hrI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmail-24.12.2.tar.xz",
+    "hash": "sha256-MWlJQ5kC3eUTDH4u+W0r7kWBI+0z0WC0eNV/mmqGQnE="
   },
   "kmail-account-wizard": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmail-account-wizard-24.12.1.tar.xz",
-    "hash": "sha256-EH/SbQUzd9ArRH9Gmi83DoCxDJeoC008LWqZzddnF2w="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmail-account-wizard-24.12.2.tar.xz",
+    "hash": "sha256-1iLd7C1ARF2IuQDN4A3lUhFJGWjxCRJaMcSYtBHBixI="
   },
   "kmailtransport": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmailtransport-24.12.1.tar.xz",
-    "hash": "sha256-XThVYrU5gaL/AXj5JVqpiXiXqKx2QeDVr1mhMKJRlK8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmailtransport-24.12.2.tar.xz",
+    "hash": "sha256-6rtEjwjvyjIJwR2ruAj61JPvkoPtF5IS0OBvyLPA6rw="
   },
   "kmbox": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmbox-24.12.1.tar.xz",
-    "hash": "sha256-2soRSNdwpp+V+uCGUNBmlA86LZI0dJn8vcknBtnY2fw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmbox-24.12.2.tar.xz",
+    "hash": "sha256-2jOXG/Sf/K7O+KL1fdbENDAbLTHtG3Ye9eISWKOSFOU="
   },
   "kmime": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmime-24.12.1.tar.xz",
-    "hash": "sha256-BsefLkPqGnF6xXZvGsAh18CeodxNTLMVgKsc6e6kHvQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmime-24.12.2.tar.xz",
+    "hash": "sha256-G1hGgrzun6TixrQEur2e89kRZGftDMAF8V2ell8wPuM="
   },
   "kmines": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmines-24.12.1.tar.xz",
-    "hash": "sha256-lpaRhTnrNbvn82acf6Cm0NuEb52TbpOSpJNqEORypsg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmines-24.12.2.tar.xz",
+    "hash": "sha256-gdp7uvVD6c4OqaCOiwq4VhY+Q/LnJZRnhu3fdM+fV5Y="
   },
   "kmix": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmix-24.12.1.tar.xz",
-    "hash": "sha256-QlVBbrTZ6ur79eWn/5NpOBs4LfwDVjaJmooyCR1N+Rs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmix-24.12.2.tar.xz",
+    "hash": "sha256-yDXuv90cSRWmddjY5N83JW5IOtUl7odOkKO1mTOMel4="
   },
   "kmousetool": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmousetool-24.12.1.tar.xz",
-    "hash": "sha256-LLBjd2OoIm52uUYaq2WNFVx6FcjHOdV726wMokntABc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmousetool-24.12.2.tar.xz",
+    "hash": "sha256-V/aiyRf98gAs5ISWDptALxSr5QSXNb3dNS1/5vd9U1M="
   },
   "kmouth": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmouth-24.12.1.tar.xz",
-    "hash": "sha256-YOTBwE0TgmAo9yHdU7Qs9ilQG+eep+4arEPgYvv7lFk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmouth-24.12.2.tar.xz",
+    "hash": "sha256-gv0NGM9Esj/tqLZAZqU5vzM9byS9E4opRTUmvMsnBV0="
   },
   "kmplot": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kmplot-24.12.1.tar.xz",
-    "hash": "sha256-x2UN1tmrJscvwzTOJLd1LP22Dh+3DG8nb2Rif1gQzwI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kmplot-24.12.2.tar.xz",
+    "hash": "sha256-pHnXoqlz83A5rjpgAmpsq4NQWj9i9vurKfezrI5vgk0="
   },
   "knavalbattle": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/knavalbattle-24.12.1.tar.xz",
-    "hash": "sha256-+pR9shz2y6q6T6hKxaPwgyD3LfPMn2YeuAjeSTaee7g="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/knavalbattle-24.12.2.tar.xz",
+    "hash": "sha256-yk8Mx6QXdHTfuwUfT/i0eBHJDutvnefXPZo3GUEowbU="
   },
   "knetwalk": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/knetwalk-24.12.1.tar.xz",
-    "hash": "sha256-/lyRQK0/L6OxUUg78V3pP/bsJx/NCSZtpyo7vAHqIFw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/knetwalk-24.12.2.tar.xz",
+    "hash": "sha256-QcNuibB1lz9BCpK8/DsVB5WsBqr2qvQfOEMTc4SWS9U="
   },
   "knights": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/knights-24.12.1.tar.xz",
-    "hash": "sha256-ljt2YPkoCiCrGd5wk8mBlpbnp3GE7gffwnSqSZS19rE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/knights-24.12.2.tar.xz",
+    "hash": "sha256-c2fenbloIY4q4LPQ/1xLi13GxGt+MmkvC6KOo+NtenE="
   },
   "koko": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/koko-24.12.1.tar.xz",
-    "hash": "sha256-BUi3mFLu6iNCqtJ16z4kZUe9NDJfsraOkRMfQBpI/I4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/koko-24.12.2.tar.xz",
+    "hash": "sha256-Ugaaq3A37t1f8V+WasiZ8Ay0vdGa41V9HmmiYGktlIk="
   },
   "kolf": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kolf-24.12.1.tar.xz",
-    "hash": "sha256-K2q/eB92qP10EhLHP8/JdoxTU/z5dkdJxzkhn+uA+Lk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kolf-24.12.2.tar.xz",
+    "hash": "sha256-zKsScLRDc5D8Uyw6fANk5xuEAuQNlt4qytkPTY3qhxI="
   },
   "kollision": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kollision-24.12.1.tar.xz",
-    "hash": "sha256-Yc7HYkVgxQ1j+i7zdaepMhBs/FTgjm5pmJYp8RzbMwE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kollision-24.12.2.tar.xz",
+    "hash": "sha256-j8dJ/u7n/qFHKTrjKRiz9vc/pViCOkzS73Q7KXEYLrU="
   },
   "kolourpaint": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kolourpaint-24.12.1.tar.xz",
-    "hash": "sha256-uncaNavVIV3SdJwEiv77ND6jANuRXiochgLKMl0T5zk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kolourpaint-24.12.2.tar.xz",
+    "hash": "sha256-MuXU4mDfN/ptf7KW+1byeCD/th+rvBk+hbaWYq7kK7s="
   },
   "kompare": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kompare-24.12.1.tar.xz",
-    "hash": "sha256-xDR67n4C7eoo6YcHjIe6Lr9KlOM+AXYLZYw14hQ+Wao="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kompare-24.12.2.tar.xz",
+    "hash": "sha256-8QaxrG0occMpd6zlYNcO+Z7h6oArBHsPYw8A9XeyBVE="
   },
   "kongress": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kongress-24.12.1.tar.xz",
-    "hash": "sha256-2z6vStvw1ovqplAxoCssj5yvy5379WWTjpY+nkamsBs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kongress-24.12.2.tar.xz",
+    "hash": "sha256-Qb0iwI3wBTG+NpD98n7Z4GiMXbvOssZQX5c31XdkjHY="
   },
   "konqueror": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/konqueror-24.12.1.tar.xz",
-    "hash": "sha256-nQ+wkit2Ym/oBJLIYKQm5tYbzWju+8YnbucuVrTBtNQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/konqueror-24.12.2.tar.xz",
+    "hash": "sha256-R5UGepJvmf6eavtIDRD/74XP554g1AaJg8ogmanL5NU="
   },
   "konquest": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/konquest-24.12.1.tar.xz",
-    "hash": "sha256-nOyBjOX8GvmowVWA8d21JZYxEfly71m3ADcFmJrrB8s="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/konquest-24.12.2.tar.xz",
+    "hash": "sha256-7o2zEcPaB6U6GrH+2RsNfNOWWsmK7088JVEvoE9359Q="
   },
   "konsole": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/konsole-24.12.1.tar.xz",
-    "hash": "sha256-Q97KQLf83cNA2xLwjQpjxTjx5UDpkZsHWi+QXnoyyzw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/konsole-24.12.2.tar.xz",
+    "hash": "sha256-JFhsPIP5yiuBTFMZ5K7viFrcz8zZTpxF26XBV0u3cmI="
   },
   "kontact": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kontact-24.12.1.tar.xz",
-    "hash": "sha256-kqjntswtantMcp84E9T+MWwSMCjGP/AIaprEkRYsOr0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kontact-24.12.2.tar.xz",
+    "hash": "sha256-HXNa24omNE5/rGDGFkoribL1IBiVKotSi6UKtaQvzxA="
   },
   "kontactinterface": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kontactinterface-24.12.1.tar.xz",
-    "hash": "sha256-mx/Hf3HiVQ1NDLHwEDIqPU25TtNJpKSwUTqDtpXtjVg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kontactinterface-24.12.2.tar.xz",
+    "hash": "sha256-Q+JHNB/bLuC1KlHtqvta0xR9UjJFoanXsIXaKDDWPUo="
   },
   "kontrast": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kontrast-24.12.1.tar.xz",
-    "hash": "sha256-5Sm1hWdyhzDJYEYPmOSSDcArCGoJZ1mWxaJYKo5634A="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kontrast-24.12.2.tar.xz",
+    "hash": "sha256-NMvxUrrW/19+ohqhhPN5UjMF8C9nRw1YpBjsZOF+cfY="
   },
   "konversation": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/konversation-24.12.1.tar.xz",
-    "hash": "sha256-L7IZY5p+mptFcvXk0jT2JXk1Lq2lLt7HYyQKPp8m/o0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/konversation-24.12.2.tar.xz",
+    "hash": "sha256-s6k5akIonufGm9aQwKiWFUXrHcV4pdOXsyC+ByUkShg="
   },
   "kopeninghours": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kopeninghours-24.12.1.tar.xz",
-    "hash": "sha256-ZoaB7QXfnQOFM+KRzXWdG0WDuCuqZSkWKNS3f8iFEn0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kopeninghours-24.12.2.tar.xz",
+    "hash": "sha256-bID/eZ7zB3yjKeD1emMpcx3ygUVAwepABINNAh0gIqk="
   },
   "korganizer": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/korganizer-24.12.1.tar.xz",
-    "hash": "sha256-8/7jiTzLUnA4daz9SAnIncJZMOOzvuLysVtLw3FpSiQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/korganizer-24.12.2.tar.xz",
+    "hash": "sha256-kFjUMNpvODrrMV65t7yMHuL1C4WBFzqTWPkKe5sKY9c="
   },
   "kosmindoormap": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kosmindoormap-24.12.1.tar.xz",
-    "hash": "sha256-iddjny3KUyMBFZtWQOTNT1F3kjIT6hu2BpJCSUWsaMY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kosmindoormap-24.12.2.tar.xz",
+    "hash": "sha256-ikOy4VdyfkSsSj7oGscEmopqQlvLQlez6CT2Fc3C/O4="
   },
   "kpat": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kpat-24.12.1.tar.xz",
-    "hash": "sha256-vBD+DCRLyS7IEBVgYX3tnVsO10N+3hlfQ6Soq0qFvSc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kpat-24.12.2.tar.xz",
+    "hash": "sha256-ACvjsoN5/Sxh0IWIieve1nD07Rj6lHdWtjQ+7qkLYrs="
   },
   "kpimtextedit": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kpimtextedit-24.12.1.tar.xz",
-    "hash": "sha256-iwpOYk3hTInNah3M12EafzgLr5aHtroYZboLilD1NHc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kpimtextedit-24.12.2.tar.xz",
+    "hash": "sha256-nVxcblQFWB9rsJMlZv7fO5me0kqkznBG1ddCc780zvg="
   },
   "kpkpass": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kpkpass-24.12.1.tar.xz",
-    "hash": "sha256-fYuYbloxS0t1X1Q6jdY/21t/8f6IullnjzoUlpH/OMM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kpkpass-24.12.2.tar.xz",
+    "hash": "sha256-VgQ5hNA9FLeUmvpAc83dM8UhE2YDpqNqJSxkzof0x7Q="
   },
   "kpmcore": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kpmcore-24.12.1.tar.xz",
-    "hash": "sha256-jhO3W/0uhuOJfLM4UJRAu8LwPdSm3ooBGLld4ZvA46I="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kpmcore-24.12.2.tar.xz",
+    "hash": "sha256-x5qw2OS9umiU+zSeGQtyr/C9HpZeeLgV97Lb0zLqvF0="
   },
   "kpublictransport": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kpublictransport-24.12.1.tar.xz",
-    "hash": "sha256-aqGlJuAauq0O2K9UhCGUlurgu+i4fnbmXeoF1H1CIcI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kpublictransport-24.12.2.tar.xz",
+    "hash": "sha256-8qI5HM/W9S9CGnzY+T7pskPzV9J8IjsptrPDicam+SY="
   },
   "kqtquickcharts": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kqtquickcharts-24.12.1.tar.xz",
-    "hash": "sha256-QkWCWTZY7AiqYxaHEpS7EUHq5XptiWZ3E5Pr1nE3fEc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kqtquickcharts-24.12.2.tar.xz",
+    "hash": "sha256-bMckjHsSlCg/xikbh1RIJcce5aNKaRkY1HHoYsK9OSk="
   },
   "krdc": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/krdc-24.12.1.tar.xz",
-    "hash": "sha256-brcKwsHTxiWqb8IEWDZr856mHREEtCvtKFJ5bHe1mk8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/krdc-24.12.2.tar.xz",
+    "hash": "sha256-67KQKM2UUKsuGCRupbb2whDF23UJXEzI1HDBVs6kAe4="
   },
   "krecorder": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/krecorder-24.12.1.tar.xz",
-    "hash": "sha256-LL6iM0musUGmGQ2M0PMM6LTG1Sw4tTOlbGiPR3svdV4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/krecorder-24.12.2.tar.xz",
+    "hash": "sha256-8VDSDTQKrcZYBC+VBvmhBHZc4eZgYg3bXkX30T2pgjs="
   },
   "kreversi": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kreversi-24.12.1.tar.xz",
-    "hash": "sha256-xnHqmQuorx5Ol4gZfkhM+9Ws3n9s2vRYC+3TbaEpCbo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kreversi-24.12.2.tar.xz",
+    "hash": "sha256-o+OPlrDTSVkFO+HAkEik7D38iODnRkjIoOX1Bmb2krE="
   },
   "krfb": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/krfb-24.12.1.tar.xz",
-    "hash": "sha256-Yrn8dKIUMTRstEeRz8LMgoNLukHhDJFubSsv/i8lbtQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/krfb-24.12.2.tar.xz",
+    "hash": "sha256-9ykEe4U8Q/jZV5DmclNMxqeqn7YkvUPLEjv7TqGrUbo="
   },
   "kross-interpreters": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kross-interpreters-24.12.1.tar.xz",
-    "hash": "sha256-qh78GsmsQAfuGe75FsUoeA3FqNkqGW4T3X6TvrcQ4TY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kross-interpreters-24.12.2.tar.xz",
+    "hash": "sha256-JaMmQOVTlvquMBBDfj11RFmwDSZipMb/rF/NlKm60Cs="
   },
   "kruler": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kruler-24.12.1.tar.xz",
-    "hash": "sha256-mlHrwiCMVhAqQhUftMxnCQkCyjm7qaL3TYc4B7737R4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kruler-24.12.2.tar.xz",
+    "hash": "sha256-qR2snzQRF4WQAxSR7uKhLxQfX8RRmUUOfL8WuE6Kf1w="
   },
   "ksanecore": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksanecore-24.12.1.tar.xz",
-    "hash": "sha256-y20M7XuBfRLk16aq2qYJ2pB3bORrCxH8c73JArGIBy4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksanecore-24.12.2.tar.xz",
+    "hash": "sha256-EIMhgjk/emPU6yI/H6/a2hyDC0zIgjDpTGDpM3+/hMM="
   },
   "kshisen": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kshisen-24.12.1.tar.xz",
-    "hash": "sha256-MRRLV64bg2Y0vd+JqGkdtxguUeNC9CY3X354lldVYcA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kshisen-24.12.2.tar.xz",
+    "hash": "sha256-fYY0cmBUDSqI21z8H7dGti+AOxrCPOiwG06GB97BoMw="
   },
   "ksirk": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksirk-24.12.1.tar.xz",
-    "hash": "sha256-7PLni4yow76YIlE4gV8LfXuSgTMRrqybBtUphKc/YWs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksirk-24.12.2.tar.xz",
+    "hash": "sha256-Hmst0H9vkSKohbD7WX6c0cdj7+9y5GtOskSt/dx/Hrs="
   },
   "ksmtp": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksmtp-24.12.1.tar.xz",
-    "hash": "sha256-pNtSYRmgClTqptQ3QuySQ/7WURJ1tmffRVn2GQ6cxE4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksmtp-24.12.2.tar.xz",
+    "hash": "sha256-9kw7j7ctQWoLI+wCHASJSAOBtV90Ay/aMUEgtSwgTNM="
   },
   "ksnakeduel": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksnakeduel-24.12.1.tar.xz",
-    "hash": "sha256-FR45HLGl4YrjeBtrskguHDHvJKhTKfBfgagtE+fY6bE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksnakeduel-24.12.2.tar.xz",
+    "hash": "sha256-DcFvWuJYbj0LJ0V6YsTh9AGaSKssu2490VL9ssWthSI="
   },
   "kspaceduel": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kspaceduel-24.12.1.tar.xz",
-    "hash": "sha256-y0sadZR/7VYQJ68U+o2FjmyuuEhBfdBm6aKZgzh+owc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kspaceduel-24.12.2.tar.xz",
+    "hash": "sha256-JhuvFZ7Yb+k5JNMCxNHM7mp0BdnxZX4xe8OiKjB8z7U="
   },
   "ksquares": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksquares-24.12.1.tar.xz",
-    "hash": "sha256-qOV0mYUpXQG0/3AstBxXGDSxqZCOydvzWshtC9O0494="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksquares-24.12.2.tar.xz",
+    "hash": "sha256-ZmyyIMO1nWDwA9gDz5F9gVUmWtImdn6VViLWbPB0F1U="
   },
   "ksudoku": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksudoku-24.12.1.tar.xz",
-    "hash": "sha256-sDXXr7XqqebxU1BdKx27nXzSqL3Jk0I7QvGNGg3PRPU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksudoku-24.12.2.tar.xz",
+    "hash": "sha256-3q6GfqxqECzZ0c1MtJPzkVaISn73OyMTFKWx/N86S+w="
   },
   "ksystemlog": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ksystemlog-24.12.1.tar.xz",
-    "hash": "sha256-+udREu5fkjElH35qXHe98t2jNQ1Njl6cqfpEt8LRV2M="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ksystemlog-24.12.2.tar.xz",
+    "hash": "sha256-ihQMlFRb2gfsqdgxmbeZWLocXe4kDBvTkCSAxr/SLZs="
   },
   "kteatime": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kteatime-24.12.1.tar.xz",
-    "hash": "sha256-5FvtUNm2OOogXM9r/3CfavNTbsgMG0XH5NYJGB4TiuY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kteatime-24.12.2.tar.xz",
+    "hash": "sha256-9szZLzGUXQfYcELtAyRQK5AXC/X/wrvl221NCfmSm0Y="
   },
   "ktimer": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktimer-24.12.1.tar.xz",
-    "hash": "sha256-XdFeQUIlgZzHSenYfBWxWZpnLLlm6/g6WRbcucsRmks="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktimer-24.12.2.tar.xz",
+    "hash": "sha256-ZNr4hBTnWMlRJh1mYdRHNVBF0Jl5UBEvnP0HTpOw+D8="
   },
   "ktnef": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktnef-24.12.1.tar.xz",
-    "hash": "sha256-T6TnPfNqWdhxuomFvR3ARtmtNwwr4ffrb27eh3+ul/o="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktnef-24.12.2.tar.xz",
+    "hash": "sha256-i4CZA58NwCBlHggE6khrEe7zwC+ISW4Je2SXBc3C5Dk="
   },
   "ktorrent": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktorrent-24.12.1.tar.xz",
-    "hash": "sha256-qgqIWBEvc9W71Z8p5Cfx+pfrFoBmuDxIlDFTCVPMFZ0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktorrent-24.12.2.tar.xz",
+    "hash": "sha256-2tZLDeRVKqCPE4wp+Pg1lsoawsdoWA8YtSWB+EnSXwk="
   },
   "ktouch": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktouch-24.12.1.tar.xz",
-    "hash": "sha256-l2R4oSw/BYuVKE8sPvZn/2OIpunrdtb6uLnnS00tRlU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktouch-24.12.2.tar.xz",
+    "hash": "sha256-MpyHstkrSM0l111aibdKq+GeEwQaSNMpM5y+gPjW364="
   },
   "ktrip": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktrip-24.12.1.tar.xz",
-    "hash": "sha256-OyBXKAbnFn4Im+z1603jG6lzuEOh1N7z/DaDb4skGJs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktrip-24.12.2.tar.xz",
+    "hash": "sha256-hRZaildpYJ4RnV/D7N2sq2Lwzgfwvz80J1ta6JsZlS4="
   },
   "ktuberling": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/ktuberling-24.12.1.tar.xz",
-    "hash": "sha256-RPm87d+AVjrRn/OLmOX7ECABKZ2U6/F6v4GlnWHMdC4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/ktuberling-24.12.2.tar.xz",
+    "hash": "sha256-coEJQFHZuf/1lJPoPrnZYq58gRIQ8FO6VCnODFNs5/M="
   },
   "kturtle": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kturtle-24.12.1.tar.xz",
-    "hash": "sha256-iUwZsVG41eHaA6f2EcNcf+Vt8+ay02IyVVyJin1GzGA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kturtle-24.12.2.tar.xz",
+    "hash": "sha256-B4dOAspapasr1+vu7byHdRQCkTmsSGS5kB5PY0XrLPs="
   },
   "kubrick": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kubrick-24.12.1.tar.xz",
-    "hash": "sha256-hPsLS83kiw3iOiYu0qKlCbkvfYhRdJI2vIsPPmLR/vI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kubrick-24.12.2.tar.xz",
+    "hash": "sha256-CyAPf5un1EUEVVczIpqkiYimvoHYT28PnI0WBq/BgmU="
   },
   "kunifiedpush": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kunifiedpush-24.12.1.tar.xz",
-    "hash": "sha256-wz1F3YR4z/uIeswlf8nvkMareAtRvmLiiOpRSKF3+QA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kunifiedpush-24.12.2.tar.xz",
+    "hash": "sha256-2Kyg64OLYCC5ZdoNg4Xv6FCyhaxGYWaUyRLuma1WfKM="
   },
   "kwalletmanager": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kwalletmanager-24.12.1.tar.xz",
-    "hash": "sha256-Hr2jlaPBdGkUVnoA70hCiScxTsSKS/cVxaILjdQBq54="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kwalletmanager-24.12.2.tar.xz",
+    "hash": "sha256-aPx0gDBoz7uEzpilol/kmJ7vlrQkGIA60iRbxR8GBic="
   },
   "kwave": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kwave-24.12.1.tar.xz",
-    "hash": "sha256-WFHXZ8ZcNdRC3j6wdO8V1JVC6ppZRpOOGXU6bqJ0fnY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kwave-24.12.2.tar.xz",
+    "hash": "sha256-DHMaitjg2jfnLZRksp+ScZ7bRPMMQlXF6rSrjpX/eRY="
   },
   "kweather": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kweather-24.12.1.tar.xz",
-    "hash": "sha256-vxtwnPiJ+n0TPzh/sJ+UXazRWt3UDwU3vRDE20rXF9o="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kweather-24.12.2.tar.xz",
+    "hash": "sha256-OVN6MIa4UTvwGcALDhVkOPpoDZTONQdQIs47xrwo1ZE="
   },
   "kweathercore": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kweathercore-24.12.1.tar.xz",
-    "hash": "sha256-nREVdkzlyhNw/QivM5ZFUc/SzeeE9GUn/INWJoDZb38="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kweathercore-24.12.2.tar.xz",
+    "hash": "sha256-5h2aO0JrFQ1x7OFk7ugk62WDOiktMbcgS7al81e9gt4="
   },
   "kwordquiz": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/kwordquiz-24.12.1.tar.xz",
-    "hash": "sha256-3yVkOey1QhNT5kO78p55ZqL1MMluY+Qyr0hQ2d1vySo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/kwordquiz-24.12.2.tar.xz",
+    "hash": "sha256-KEJs72iRL7NW08jljCFob2xWKZ66uqz2/74j3oAc1r4="
   },
   "libgravatar": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libgravatar-24.12.1.tar.xz",
-    "hash": "sha256-xlxhX0SSx8WxDtxm6c+ihm2uqn9PHbJrWDRA2m0TOr8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libgravatar-24.12.2.tar.xz",
+    "hash": "sha256-3AXnNaw8NBIj6yDVygDTBWyUYO1jYDza8PADUX5YWDE="
   },
   "libkcddb": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkcddb-24.12.1.tar.xz",
-    "hash": "sha256-EoXOIdrkZmsyXQF7Q1BduJo7DIzj4RkC4odZ/qIrjqY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkcddb-24.12.2.tar.xz",
+    "hash": "sha256-I0VEZA0NLzWDVP5l11cYdvdDmc9P7iY8dvfO1c7ymzE="
   },
   "libkcompactdisc": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkcompactdisc-24.12.1.tar.xz",
-    "hash": "sha256-031IkQ1MFmL6Mp66YHQtE7Ir3/Rnh7E61epnKBQHlB0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkcompactdisc-24.12.2.tar.xz",
+    "hash": "sha256-AjKy/AnE5aOw259OEYk78Vttqwt5XPLljY7rwICm7Zg="
   },
   "libkdcraw": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkdcraw-24.12.1.tar.xz",
-    "hash": "sha256-K1q60LS/8pRQD/oLosM9tc+f9aqpx9tOsb40B9eIXFQ="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdcraw-24.12.2.tar.xz",
+    "hash": "sha256-7wXIhmkgFwFVbqwJf1HPJkopfTtF24wGRl8jRf9c65Y="
   },
   "libkdegames": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkdegames-24.12.1.tar.xz",
-    "hash": "sha256-foRap8tk/vSCPzxJ1ZoDM0MTtUQ50YJb4sKltgZC/ng="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdegames-24.12.2.tar.xz",
+    "hash": "sha256-sxKcU3xE2LvTrYfCcgRO+lwWTK4fVuj9VKUOemx3c9o="
   },
   "libkdepim": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkdepim-24.12.1.tar.xz",
-    "hash": "sha256-cci3F/j6lBZWOANsI5vrgbeIQpmmzREq6H8gI6z4dDg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkdepim-24.12.2.tar.xz",
+    "hash": "sha256-/imGq5pMzyr1bWuRon45EgLEYph3uUyqDI2O/goWr3Q="
   },
   "libkeduvocdocument": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkeduvocdocument-24.12.1.tar.xz",
-    "hash": "sha256-C+Km1wFhoU6Ul7Q1nODqE1INVCk6XbEII4oFvLOPh7k="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkeduvocdocument-24.12.2.tar.xz",
+    "hash": "sha256-X++w3FIEHNk3/pJXomRot0DTFxRpHP1hCOtm3nrezqg="
   },
   "libkexiv2": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkexiv2-24.12.1.tar.xz",
-    "hash": "sha256-uOBRocacJxfUeEHq+B0r5WHDqVz/xnSScOVuCRLpdxw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkexiv2-24.12.2.tar.xz",
+    "hash": "sha256-95f9j0QvV43kZLorhhuday0C4jUaP/tqpeVM4pR8LI8="
   },
   "libkgapi": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkgapi-24.12.1.tar.xz",
-    "hash": "sha256-NUZMYSYj/vF3N7al6Nve2+mHFEzHoC637MDwj/NDoMw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkgapi-24.12.2.tar.xz",
+    "hash": "sha256-gkTrQ0mNBjQ8oA0OrOE4/dXHzGcyDOcF97vvEl8dGIw="
   },
   "libkleo": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkleo-24.12.1.tar.xz",
-    "hash": "sha256-V/pQ9GYWB6lF6sNo9nJj96Q1+vhR9hg3dLN6+wCWUsk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkleo-24.12.2.tar.xz",
+    "hash": "sha256-1aRl3+dKQdBtr0DOxJJgWnvVnvtar4cjUFMzJ4MZUZI="
   },
   "libkmahjongg": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkmahjongg-24.12.1.tar.xz",
-    "hash": "sha256-qOWUA46KwhMrjDWcyWGPyKCebGBOPSKZ/2356cx82fo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkmahjongg-24.12.2.tar.xz",
+    "hash": "sha256-UPrEn8Yeh28u23DaJBBGRzSIgZjLb3piswKi6RWRJjA="
   },
   "libkomparediff2": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libkomparediff2-24.12.1.tar.xz",
-    "hash": "sha256-wi0q8M0gB5tM1EkEOSQNMAmTT3HSB5C7w79dKL5n538="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libkomparediff2-24.12.2.tar.xz",
+    "hash": "sha256-xkwCKCVUFsxssGF/fzBqFAPwLj3MYT+MO6k4PvlZN7Q="
   },
   "libksane": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libksane-24.12.1.tar.xz",
-    "hash": "sha256-6oWRXAzDM2SP/0jsK3ddSmCNhdtT69JNCqCMqG4NaOs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libksane-24.12.2.tar.xz",
+    "hash": "sha256-zDij05lSX4qfK2InHkYHlKY3aoWMIUC6tzuwQF+FoGI="
   },
   "libksieve": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libksieve-24.12.1.tar.xz",
-    "hash": "sha256-s05iLjV/Q6E2BrfQEIOP89n375RJN4ZeNdrhEMeG2us="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libksieve-24.12.2.tar.xz",
+    "hash": "sha256-9iONSisK47y5I/6kxQLlptdjBljFxci8sK2CRDQtqYs="
   },
   "libktorrent": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/libktorrent-24.12.1.tar.xz",
-    "hash": "sha256-bnGS2pV8XYqSN7T4pF3f/aemfgnwhKNdyF2Vtc9UZMY="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/libktorrent-24.12.2.tar.xz",
+    "hash": "sha256-y/CjVreg7/pw36+3Ohexw/gyl8yW1kygJr5IHW4v7zU="
   },
   "lokalize": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/lokalize-24.12.1.tar.xz",
-    "hash": "sha256-b0IDGRdshBkcx/R1h7N9RWhlO9utqvZBk9eGTmyUp5g="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/lokalize-24.12.2.tar.xz",
+    "hash": "sha256-gwXQmHRlJtGXTnQZ8xYvMPsXl+AQmXHLyYADNlaS8zY="
   },
   "lskat": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/lskat-24.12.1.tar.xz",
-    "hash": "sha256-i/FJ+M5mxssDLRH9PQNjDxM55cv5rop3rLWPhhjD4ds="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/lskat-24.12.2.tar.xz",
+    "hash": "sha256-w14CgaUCEp6TtLPMPvMGPT+eKjbyRTU5CJ1ZUpvgq04="
   },
   "mailcommon": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/mailcommon-24.12.1.tar.xz",
-    "hash": "sha256-HNL0wQoE3y6hKa0MvqON13L33yPF/RYHmA6vFKUA2Mo="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/mailcommon-24.12.2.tar.xz",
+    "hash": "sha256-xYqEskIE8vdo/HLjysMVnea+JbNGpiy1jbDBom0rT70="
   },
   "mailimporter": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/mailimporter-24.12.1.tar.xz",
-    "hash": "sha256-SCYjSL8Y4ZM24yFKOJjgI4A33dUu0/al3Oyq1bX1A1E="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/mailimporter-24.12.2.tar.xz",
+    "hash": "sha256-92xAD664mD9cJSuhpOD+sQSg2HH7+LbXWiYgotz00kE="
   },
   "marble": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/marble-24.12.1.tar.xz",
-    "hash": "sha256-Lcqnzv7efk3KfRptz7KgDDAYOBWBZ7DGSXQHeuKhkvA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/marble-24.12.2.tar.xz",
+    "hash": "sha256-g9CkWdyHp6wOQhxLXmNPFLjVE6H5P6j/G7Q83Ie4258="
   },
   "markdownpart": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/markdownpart-24.12.1.tar.xz",
-    "hash": "sha256-Vj5w3PWshXMJ9nWubM4kA6i22qH1cRqf/rz0dI4vRYs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/markdownpart-24.12.2.tar.xz",
+    "hash": "sha256-wQnBGmgsksrnAzIWPF07uKasYWMQGSb0wx/Eb9dscbM="
   },
   "massif-visualizer": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/massif-visualizer-24.12.1.tar.xz",
-    "hash": "sha256-OVhz5nRYMb/tTiQbXbGzeqb0n3M4X0txu9Fe717Egiw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/massif-visualizer-24.12.2.tar.xz",
+    "hash": "sha256-f5zCbw+PLtFdXDI8rBiGG0E0vVpx2cxougKt/W2ayPs="
   },
   "mbox-importer": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/mbox-importer-24.12.1.tar.xz",
-    "hash": "sha256-OIzXxrClrs9H6rYO6rRbz1k5CnPLUheX36ZZU/yROKs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/mbox-importer-24.12.2.tar.xz",
+    "hash": "sha256-23UshIK8/xYFg0gvorfv8RY8MS0pT4F4URDGvQgm0iY="
   },
   "merkuro": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/merkuro-24.12.1.tar.xz",
-    "hash": "sha256-lSnvnyTwTnF+aonR1Xg4qPgVWkoUks1HM4M20CxxTaM="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/merkuro-24.12.2.tar.xz",
+    "hash": "sha256-ElZ8C6Nvs+Pskp8BvfjdHB3la0tvghICqo9QlH16h9o="
   },
   "messagelib": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/messagelib-24.12.1.tar.xz",
-    "hash": "sha256-42jlPvH54F+yTtrCM4jwVsqkycWD9Agtr0WMIg3NHm0="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/messagelib-24.12.2.tar.xz",
+    "hash": "sha256-9BESdF/uF4pHa2v79uAn2wJ/VwG0dKemuOph1Jg0lfU="
   },
   "mimetreeparser": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/mimetreeparser-24.12.1.tar.xz",
-    "hash": "sha256-0dmoyF0BYROBypcOx8dMtI44kcg9KYibF7lsw8RG9kI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/mimetreeparser-24.12.2.tar.xz",
+    "hash": "sha256-7bI+Kkw5BSpa1Auy4HWcRcQf42RNjzc53QakKvILCko="
   },
   "minuet": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/minuet-24.12.1.tar.xz",
-    "hash": "sha256-KdAKIAKqVsO67ATmrhxrONeXfze9WJ7mFjZ8qOhzN5s="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/minuet-24.12.2.tar.xz",
+    "hash": "sha256-JBbN8yX3IxRY0S7OsV1sgXe/7TvVZ7aDEGAtS8SjnHQ="
   },
   "neochat": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/neochat-24.12.1.tar.xz",
-    "hash": "sha256-OBy2Xv9l1YhU3bt953pWptm/lOxVzMc+sx0NEpdvRJc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/neochat-24.12.2.tar.xz",
+    "hash": "sha256-yyb6/2J0sJkofknQ1EMS38VuLgfZdaYuKZdJBm3CNHY="
   },
   "okular": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/okular-24.12.1.tar.xz",
-    "hash": "sha256-u1BcEknMWYs94yj43gtXZW+7REW0oxPSPZSKlSnivyA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/okular-24.12.2.tar.xz",
+    "hash": "sha256-A2zCfeqQCj6uJ96eL7VA2VaKGZXYQ2abqio2wuQVVt4="
   },
   "palapeli": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/palapeli-24.12.1.tar.xz",
-    "hash": "sha256-IOyNG7ZpnJOH50vpFqmto58FvR2BgX8teg3jxPYQk+M="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/palapeli-24.12.2.tar.xz",
+    "hash": "sha256-uegau9gJLvZ2BC4xXQdq5EE0Ps5cGXvIohpmEbUV+Sk="
   },
   "parley": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/parley-24.12.1.tar.xz",
-    "hash": "sha256-4kRgy0ZqqmpfbnjvsvE8sSwJMTO4FiTr7gnXuO4owJ4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/parley-24.12.2.tar.xz",
+    "hash": "sha256-fYKu+uYF7m9OYQ2G5aMceBiKS/oUB1YRPqPtd0a/9l0="
   },
   "partitionmanager": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/partitionmanager-24.12.1.tar.xz",
-    "hash": "sha256-mo8B2lavc1XytyFe/esk4KN5MEqifntIA5uu+FUso7A="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/partitionmanager-24.12.2.tar.xz",
+    "hash": "sha256-i1D8K3XsV+2xkrbidBBocZlGtJVPZ4jH/YQ8Ki5s25w="
   },
   "picmi": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/picmi-24.12.1.tar.xz",
-    "hash": "sha256-SGLJRfUVzRSO9iIXWS2SdLTpJ7/Gm8ipEXXzqMm7rPc="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/picmi-24.12.2.tar.xz",
+    "hash": "sha256-S1WuiJTSTEbUZSgaq5mtzSZz/BRc67W/SKKj1HdG//g="
   },
   "pimcommon": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/pimcommon-24.12.1.tar.xz",
-    "hash": "sha256-5NWvLJpUZBdqNpkuXRUCUTPyz4slvYSpI8iuHmWTnbs="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/pimcommon-24.12.2.tar.xz",
+    "hash": "sha256-aUjpkwtXBpRDR/3uxpzSv9UzMTEpGXgq7BEf6lfZZQw="
   },
   "pim-data-exporter": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/pim-data-exporter-24.12.1.tar.xz",
-    "hash": "sha256-b38cfBktMV3q8kbv/4Bq9aT1+uo1Cg+AcLLwT4AitUA="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/pim-data-exporter-24.12.2.tar.xz",
+    "hash": "sha256-4jxvzMgVdXXKIXFtQWds8KrH2ac4jr7LKtbzzGC3aQs="
   },
   "pim-sieve-editor": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/pim-sieve-editor-24.12.1.tar.xz",
-    "hash": "sha256-lBb1Dec0lsoUKgSd7Wr5PBq+w6ie0uTa+Uipfp6QDnw="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/pim-sieve-editor-24.12.2.tar.xz",
+    "hash": "sha256-n620XLI4t2aoLeE3USmtsOx9nPTllfVBAIiQGTwy71A="
   },
   "plasmatube": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/plasmatube-24.12.1.tar.xz",
-    "hash": "sha256-B4gWsJXf9iAlyOg+rG4PDye6vcMz+s63RE58TellywI="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/plasmatube-24.12.2.tar.xz",
+    "hash": "sha256-TXLb4CVaJ0z2gJ3TToxsPj540fD/8BkEg8l9BgZnVVQ="
   },
   "poxml": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/poxml-24.12.1.tar.xz",
-    "hash": "sha256-QA2kdALiuyouH55p1+A5lAUn3r22Ybb2CHEV/wGsc9U="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/poxml-24.12.2.tar.xz",
+    "hash": "sha256-L9bZ0ectak9RMSGU1jzFbCOREUvJV4UOesfnXZDYg5k="
   },
   "qmlkonsole": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/qmlkonsole-24.12.1.tar.xz",
-    "hash": "sha256-qs1xVChaMMhEPhdDLkoOPeOBNO6yoSlF2Tg/C6by+r4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/qmlkonsole-24.12.2.tar.xz",
+    "hash": "sha256-3KT2kEf+0xXXFYJiEygaiam9OyX24tPjxuiug+E6VEo="
   },
   "rocs": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/rocs-24.12.1.tar.xz",
-    "hash": "sha256-12jDasC2JShScR8vxu9bockCch10k5kN+TrWatYQ2Ic="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/rocs-24.12.2.tar.xz",
+    "hash": "sha256-XGOGSG6vGOfYVGIVdkcn+hF/o2sTS5eniSetveeavaw="
   },
   "signon-kwallet-extension": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/signon-kwallet-extension-24.12.1.tar.xz",
-    "hash": "sha256-hSGO1Z3uNlsHVcGRJl9udRxhh/s85UvJo+N4Yj0dsww="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/signon-kwallet-extension-24.12.2.tar.xz",
+    "hash": "sha256-bV4CxDoZmJuxOppF4EFqkNH6vbRXoDV27PkZLSXgseA="
   },
   "skanlite": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/skanlite-24.12.1.tar.xz",
-    "hash": "sha256-VShJ88CS19GydS8T0VkTtExhNdZ6pkMoo2s5b+FcL4s="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/skanlite-24.12.2.tar.xz",
+    "hash": "sha256-1CxEMb65Fmx/CXt0Fni+XxHPFrAJ8yYk9NRpojd9eCQ="
   },
   "skanpage": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/skanpage-24.12.1.tar.xz",
-    "hash": "sha256-8D1C3+YxD0iFY2HYMcTaf9YM4GCCR6ryyS3IVcE7KFk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/skanpage-24.12.2.tar.xz",
+    "hash": "sha256-RwDjZdqcdxYUKTbQwbQt6/yBEhqPffzhQjuRlRSnnZ4="
   },
   "skladnik": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/skladnik-24.12.1.tar.xz",
-    "hash": "sha256-QsS1HoRTGaKR3JjSBeuhpSzt4NyhLIKAPnXscWQxJ0o="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/skladnik-24.12.2.tar.xz",
+    "hash": "sha256-29pnBCFacRl5mwVT7J6lmbtzO0iYqqLpaz+412+lHzk="
   },
   "spectacle": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/spectacle-24.12.1.tar.xz",
-    "hash": "sha256-33EOA+vxUTOpdgqgqoPrG9hTU/fEoUqDTF9AGwlMuZk="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/spectacle-24.12.2.tar.xz",
+    "hash": "sha256-fJGlkUo3v8ak6zTZaKYMiy8oa6LvHj3OIXsSld9mzT8="
   },
   "step": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/step-24.12.1.tar.xz",
-    "hash": "sha256-oy/FV4qnuV9oQdTA+3pCc4Xcms4cu3VSRDAggdbSt04="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/step-24.12.2.tar.xz",
+    "hash": "sha256-WuKXynZzecxNa6YQURidtOOnwNuCefEYDnKLZo6u6jI="
   },
   "svgpart": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/svgpart-24.12.1.tar.xz",
-    "hash": "sha256-V/wu96WzsC6BE8Oe4q9Fb4FDhsQHnu4iBHzh/+5ppeg="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/svgpart-24.12.2.tar.xz",
+    "hash": "sha256-c44j/pTMIjuaF2f0FqGstDs2T81x+0INIheFPwxmX50="
   },
   "sweeper": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/sweeper-24.12.1.tar.xz",
-    "hash": "sha256-fkP+EFYuRQ/qvM+MxcimFkNQRa0oiHLJAEOaAYGRt8A="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/sweeper-24.12.2.tar.xz",
+    "hash": "sha256-+8uqrOiImFfp12wBrSbcvWSbaITsJtuu3Ncjd17/N+k="
   },
   "telly-skout": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/telly-skout-24.12.1.tar.xz",
-    "hash": "sha256-5uvuTgzC2Fy64L6v27M9go+VhaHUzb2tGjqSdUIpGGE="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/telly-skout-24.12.2.tar.xz",
+    "hash": "sha256-+EQSy8PxOvAZlIBGJ5WjRpdkmP9CrtAu1ea/lIRBP4g="
   },
   "tokodon": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/tokodon-24.12.1.tar.xz",
-    "hash": "sha256-6+1UkTQJ2WIUq99q58DFdu0/od1jwP75ncbUjt4G8H8="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/tokodon-24.12.2.tar.xz",
+    "hash": "sha256-y80qlmiaNUVhOXLchwQ5hlDLg8KwwpD2G3yticW+d2M="
   },
   "umbrello": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/umbrello-24.12.1.tar.xz",
-    "hash": "sha256-SXlwh+fhGpz2wSS3KJ1BuRohLDuuY+UE2lhiZfICh4c="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/umbrello-24.12.2.tar.xz",
+    "hash": "sha256-yVY3lgzEnyrhKOdkYaEzFBY7VGfKz+dW9o3g43h49cs="
   },
   "yakuake": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/yakuake-24.12.1.tar.xz",
-    "hash": "sha256-ZD9GbqVYyTHzatbu+YYQZHDdc+h/ca6QtdX7tqK2zY4="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/yakuake-24.12.2.tar.xz",
+    "hash": "sha256-gPpehFw2E0mqpIXBB8LzR6aS1gtX5ciVb5iAMTG8dkc="
   },
   "zanshin": {
-    "version": "24.12.1",
-    "url": "mirror://kde/stable/release-service/24.12.1/src/zanshin-24.12.1.tar.xz",
-    "hash": "sha256-UW08q3uk1iX+gSTv3QrNpdqpOHosY3HwyFie6f+pOFU="
+    "version": "24.12.2",
+    "url": "mirror://kde/stable/release-service/24.12.2/src/zanshin-24.12.2.tar.xz",
+    "hash": "sha256-kU/qw1NJTQkyGKQXJ6P/IVax7D4ptEflUhHNlT3avBA="
   }
 }
\ No newline at end of file
