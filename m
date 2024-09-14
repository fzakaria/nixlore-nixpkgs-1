From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Frameworks 6.5 -> 6.6
Date: Sat, 14 Sep 2024 06:24:06 +0000
Message-ID: <341755.patch.88035c347d10@nixpkgs.nixlore.dev>
In-Reply-To: <341755@nixpkgs.nixlore.dev>
References: <341755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341755/commits/88035c347d103bf7dbffd4afeef7e3a5391aff11
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kwallet/default.nix    |   3 +-
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 2 files changed, 218 insertions(+), 217 deletions(-)

diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
index 3fffce1f3068..32fc1612237b 100644
--- a/pkgs/kde/frameworks/kwallet/default.nix
+++ b/pkgs/kde/frameworks/kwallet/default.nix
@@ -1,10 +1,11 @@
 {
   mkKdeDerivation,
   libgcrypt,
+  kcrash,
   kdoctools,
 }:
 mkKdeDerivation {
   pname = "kwallet";
 
-  extraBuildInputs = [libgcrypt kdoctools];
+  extraBuildInputs = [libgcrypt kcrash kdoctools];
 }
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index a75d47e25640..dc6ee319c243 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/attica-6.5.0.tar.xz",
-    "hash": "sha256-bOgGGNxSp6LEikJWFxYexGtxJtBeyyMHbmVf3h1gEOY="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/attica-6.6.0.tar.xz",
+    "hash": "sha256-4jcOfwoORyEYDDZDQvR7yXTPO0XEXHzp5wxdm6UjC+M="
   },
   "baloo": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/baloo-6.5.0.tar.xz",
-    "hash": "sha256-2ARstuffHVuDEK7U5Nxx7IN5tgJ0S5DQj6nxS9pHpq8="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/baloo-6.6.0.tar.xz",
+    "hash": "sha256-ewl1JtHIyQzbgSapQf9OFZ+AD8//b4EmaDc9e5tbtxk="
   },
   "bluez-qt": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/bluez-qt-6.5.0.tar.xz",
-    "hash": "sha256-8CNHZvwa+UEHCNCIbu8wQXWwmluZxIwOuHeoD+xqpl4="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/bluez-qt-6.6.0.tar.xz",
+    "hash": "sha256-GiqAW6EmOcF4TS9Un16Y8hD8jRh4xcp3CTbqyCfI6wA="
   },
   "breeze-icons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/breeze-icons-6.5.0.tar.xz",
-    "hash": "sha256-ym6PrvhIkXUOvCQNC5n0JBTl9kNnjVsa6UvLrVUasMQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/breeze-icons-6.6.0.tar.xz",
+    "hash": "sha256-LYzMQn7IZLZBfqvjqv6bH2hXvypP3NDcXABkExSOZtk="
   },
   "extra-cmake-modules": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/extra-cmake-modules-6.5.0.tar.xz",
-    "hash": "sha256-jzwsoeUCmQYp87aFBxifwPkS88qyebUA2ske5wMaSc8="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/extra-cmake-modules-6.6.0.tar.xz",
+    "hash": "sha256-IG4j4Fuok0rHonXI/dNwQWX1WIeNPb4ymfmRRzmXzLg="
   },
   "frameworkintegration": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/frameworkintegration-6.5.0.tar.xz",
-    "hash": "sha256-xXtVdC5gLSyFyQAhWOiP4HfToWTGjtUMd2cqdOEaDfQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/frameworkintegration-6.6.0.tar.xz",
+    "hash": "sha256-6llMOVegn9y4VxHUvf9tkjwOPrjsSW5WhlhfxWcj06A="
   },
   "kapidox": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kapidox-6.5.0.tar.xz",
-    "hash": "sha256-8lQvIiEUdJh5mJActIrSIC7lFWzzmYBYhOFEnZhgo6E="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kapidox-6.6.0.tar.xz",
+    "hash": "sha256-55ydq7bbMXCDid1HqL3UjRamCgLlyytV80fQOm/H4rc="
   },
   "karchive": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/karchive-6.5.0.tar.xz",
-    "hash": "sha256-5VMCU8cN4CSSbhmFFU+RFfAq9Qx9mYqHSjF1tARETnk="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/karchive-6.6.0.tar.xz",
+    "hash": "sha256-UenSHLh+IkG8pqaeFJZmHQXQClgRB7/PmFmqnnCsrBs="
   },
   "kauth": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kauth-6.5.0.tar.xz",
-    "hash": "sha256-GvUXpQnaHF3bRCDXQwiUt1FWLgfMTBNKvg3LYGNY05Q="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kauth-6.6.0.tar.xz",
+    "hash": "sha256-BPteP/Zy8x9sPy5ApZ2cdEelJRuZ2+X16mf1SkyYHzo="
   },
   "kbookmarks": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kbookmarks-6.5.0.tar.xz",
-    "hash": "sha256-l9q86uWw6sEQfEnFDR19mn0muSRsmrU9EjmQUlxV++w="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kbookmarks-6.6.0.tar.xz",
+    "hash": "sha256-MtC0ynRtsrK9Kk5SgvSsq6CEucoQRJWitFC5riRWt9c="
   },
   "kcalendarcore": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcalendarcore-6.5.0.tar.xz",
-    "hash": "sha256-baWZ9e0V9s5UwvkoAm7i9k7dL+DVIDtPULv4mosh9SI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcalendarcore-6.6.0.tar.xz",
+    "hash": "sha256-GrY5BBH4aB4FWcx7PC87Q4TWB6QIaBB3U1/5k2BjYvg="
   },
   "kcmutils": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcmutils-6.5.0.tar.xz",
-    "hash": "sha256-64R07FrmIONh5u+XHj7BSsaAe+LfjgLSfn2K6brcqZM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcmutils-6.6.0.tar.xz",
+    "hash": "sha256-jxufJs57BVzsRqlSHqt1+RCunDlaraiNbYLPOVRZsnA="
   },
   "kcodecs": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcodecs-6.5.0.tar.xz",
-    "hash": "sha256-6Wwi9UcOOVkazbsB6FID5dLxecgLGMKlmRln4Wr5Hgg="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcodecs-6.6.0.tar.xz",
+    "hash": "sha256-2dwuMpSqMmhJkL3gG7iN7bJhCijXwdYqF4o5P6VmEjs="
   },
   "kcolorscheme": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcolorscheme-6.5.0.tar.xz",
-    "hash": "sha256-MjtV3TfcQIzMFY3yzlyKRrYo+TVdKneRbkVlr86QtCs="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcolorscheme-6.6.0.tar.xz",
+    "hash": "sha256-ZXg54f+BQf8JcFvpEuJ2otyY3xIvW8wv3D7RHRAQDNE="
   },
   "kcompletion": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcompletion-6.5.0.tar.xz",
-    "hash": "sha256-d4r4DlAV9Jzh4d3mGAv1EWeh9d+xLQfHMha1+oBO7fk="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcompletion-6.6.0.tar.xz",
+    "hash": "sha256-uAZZsx+tQ30Z7JSGQF1J+NsM6nCWKeO0/w6ykszxC0M="
   },
   "kconfig": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kconfig-6.5.0.tar.xz",
-    "hash": "sha256-5I5TFdNJHd+4eKvxJKbhSIamMXhX+mP0EezXINqKXRM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kconfig-6.6.0.tar.xz",
+    "hash": "sha256-BwvQGbB+FSAeTHBytxM3x19pF0B0BqGnEH/KG/8oVf4="
   },
   "kconfigwidgets": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kconfigwidgets-6.5.0.tar.xz",
-    "hash": "sha256-pIBGg/wEd/tQXEEERBZL8oA//CFtIhYJoL5YQoA+VhI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kconfigwidgets-6.6.0.tar.xz",
+    "hash": "sha256-g7FBhnYJqOY+PL6HTlGfLT2KU/99zpWLgVfGl9XMWHI="
   },
   "kcontacts": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcontacts-6.5.0.tar.xz",
-    "hash": "sha256-txHgmEaaWCEES/mb100KFrgEcxo0fPU2CaS9G1+l/cQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcontacts-6.6.0.tar.xz",
+    "hash": "sha256-mfBSfUm8az+9yRxLfttnyGk256TIzYgb2dou7fVmbWw="
   },
   "kcoreaddons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcoreaddons-6.5.0.tar.xz",
-    "hash": "sha256-Xg4dKdzU4E50WE3xV3066f+9R8zbhO5WItHtI3Pl75g="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcoreaddons-6.6.0.tar.xz",
+    "hash": "sha256-Wrqav5NOLa9fcIN8usCIYH/ovVBeFyxK9s2qzdolxQs="
   },
   "kcrash": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kcrash-6.5.0.tar.xz",
-    "hash": "sha256-hwxs4VEyzDBAvFk0RxJe08JWtpi6Izt1hDD05yUxm/M="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kcrash-6.6.0.tar.xz",
+    "hash": "sha256-+0rK9nCo4fYberIfzGzxMg0vZkWgNyqUYjxg33sImN4="
   },
   "kdav": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdav-6.5.0.tar.xz",
-    "hash": "sha256-kA+7i2MtlGzTXoJuZPUFBzRhUfG1+0ATeJCrwolu788="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdav-6.6.0.tar.xz",
+    "hash": "sha256-gl7Z3l/JTiKPzNSvSM98EBwLvje79jhc+Bggu+r3eOc="
   },
   "kdbusaddons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdbusaddons-6.5.0.tar.xz",
-    "hash": "sha256-r6z5/116LdKUUgcYUI0z6t8/Y6lXCR0wpopFqx7wqP4="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdbusaddons-6.6.0.tar.xz",
+    "hash": "sha256-UhMV+A0x4ttOQ0Tr8kNqIudUdbcO2r6BV/SvtKLLQq0="
   },
   "kdeclarative": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdeclarative-6.5.0.tar.xz",
-    "hash": "sha256-s8QVLJcuPVNkXxyIdXp4zltm+/Tst25Nad940qs4z4M="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdeclarative-6.6.0.tar.xz",
+    "hash": "sha256-OooyFeWlrpoufmexeo/qtkEdcp3wNnEC4JTI16X/WLY="
   },
   "kded": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kded-6.5.0.tar.xz",
-    "hash": "sha256-KSypQazGnEQ/R4lep4RJOwj9Vzr+D06Z9fQrigKZVLA="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kded-6.6.0.tar.xz",
+    "hash": "sha256-zJY5dfgN4ZBuizmXBXmvIRE4xYKxYw2vKAuimbLT+f4="
   },
   "kdesu": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdesu-6.5.0.tar.xz",
-    "hash": "sha256-A8CNC7z3HvEi6+PJexCQkq2ehxnSDTQdhRBge9qas5M="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdesu-6.6.0.tar.xz",
+    "hash": "sha256-1awSfjshjaenhfpgZJCwUsCdSBvP8CJ7RdQu8OPzSl8="
   },
   "kdnssd": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdnssd-6.5.0.tar.xz",
-    "hash": "sha256-N/0lTDm2b8obUviYwEXzIqDqMXfJJ5QZecy3ubmOv/0="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdnssd-6.6.0.tar.xz",
+    "hash": "sha256-N0PqPxVjWNaUXfaeZ8mMafQ4QTYgxqxyhtBCc0IVf8c="
   },
   "kdoctools": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kdoctools-6.5.0.tar.xz",
-    "hash": "sha256-eB4a4iLuHlTMYxBBLDcJ4MM+HE/4JHDSlg1uXapgAd0="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kdoctools-6.6.0.tar.xz",
+    "hash": "sha256-FJ4LRCKQ+LydKgyZyOJ6VzWjqDhwqC3gB+SHUp8KrUQ="
   },
   "kfilemetadata": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kfilemetadata-6.5.0.tar.xz",
-    "hash": "sha256-V0QZgj1/44nfxrwUGwqRUf2tpnFbmFyCaSk8DAT9wPQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kfilemetadata-6.6.0.tar.xz",
+    "hash": "sha256-IYzLySbh4mdl9yE7iqzn69qnhUZO+tK7YPjmSDYs/qA="
   },
   "kglobalaccel": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kglobalaccel-6.5.0.tar.xz",
-    "hash": "sha256-iDoc9I/EuM4iq58UO2vdVGrDD74pyQ1ANfsq3zijOaQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kglobalaccel-6.6.0.tar.xz",
+    "hash": "sha256-SSlepeSgGCIqm0g+fA+458+0t2GpKSCx4TRU/Y+F/oE="
   },
   "kguiaddons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kguiaddons-6.5.0.tar.xz",
-    "hash": "sha256-cZP6kwuF+m5/2jqF8eUvNi7NPhEOgAVdkITur66sSAc="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kguiaddons-6.6.0.tar.xz",
+    "hash": "sha256-vKo25MBGpK2tvmu7hkkWnBsblqtolT4+oZV9e4fBgzE="
   },
   "kholidays": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kholidays-6.5.0.tar.xz",
-    "hash": "sha256-hKAwhf+vqwbNKKMhVLD+RpT1izfSHxRogYtf7CxkPco="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kholidays-6.6.0.tar.xz",
+    "hash": "sha256-cSsr4xiZcCK+KDdBlaSejHyioTApWqtqznuI1+wPKw8="
   },
   "ki18n": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/ki18n-6.5.0.tar.xz",
-    "hash": "sha256-eHPTaorkUnRdWBAOfNoGfq5jLHh8H8WjxjpwcqrPp/w="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/ki18n-6.6.0.tar.xz",
+    "hash": "sha256-WCtMWLtpgDQSMi09tlb9T1/eFU6sGsibLGvJBcW2Hm4="
   },
   "kiconthemes": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kiconthemes-6.5.0.tar.xz",
-    "hash": "sha256-zcTFeI4LP4jyWqR01R1DSW5MdCd3+IAl7y+mBvJyEzE="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kiconthemes-6.6.0.tar.xz",
+    "hash": "sha256-LQCxeSnYhkJTlelsTBi/Xo378/HKwtrBmabyrFrzWyI="
   },
   "kidletime": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kidletime-6.5.0.tar.xz",
-    "hash": "sha256-ttx9bq22QiSAAPFlFVpy0t+rbBqT4BMPj4M5SnYo6vY="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kidletime-6.6.0.tar.xz",
+    "hash": "sha256-gkgKbwYDnCt+BKdcafEVGxeE7ce80nCXrGJksaoV9Cc="
   },
   "kimageformats": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kimageformats-6.5.0.tar.xz",
-    "hash": "sha256-xkq3NkdyZPigzkQY8L5imtDxegeBYbJ3NwDTuWynUCI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kimageformats-6.6.0.tar.xz",
+    "hash": "sha256-G0zaFPlgiPjeGQyb5/vjUKgKVcPuKo/5ENoNmZLE3a8="
   },
   "kio": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kio-6.5.0.tar.xz",
-    "hash": "sha256-nIv4NTRXejItRjPSQdl3C8i6ikViTi8EHhuNvbwZihM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kio-6.6.0.tar.xz",
+    "hash": "sha256-l3+fB26vJJ7N2WFyQzQybD86Hn2M/MbKE3DzkMdqJ2Y="
   },
   "kirigami": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kirigami-6.5.0.tar.xz",
-    "hash": "sha256-Q6c7Fh4chdo+rcY+fMbBs8aGqlaVGw0OLfSizBM0dZw="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kirigami-6.6.0.tar.xz",
+    "hash": "sha256-mAnM5wPfqK/ixk4Zb5DANYUOLkMqm9kM4ypAhlNop/4="
   },
   "kitemmodels": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kitemmodels-6.5.0.tar.xz",
-    "hash": "sha256-NuwEs/0lJJoc6c/QiCTywuQO9NVCJOEY4G+iHF+aT3Y="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kitemmodels-6.6.0.tar.xz",
+    "hash": "sha256-/gZ3vW6vK8zTUOe4DuusOCkI/COIr2cWFxrXdBfueAI="
   },
   "kitemviews": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kitemviews-6.5.0.tar.xz",
-    "hash": "sha256-B/OziAWXmVqbvDybxH26K82STsUDtCPthWbn6AXLtpw="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kitemviews-6.6.0.tar.xz",
+    "hash": "sha256-p6QwwMN7Z4F3SrfuCEX5vgkBQkpe1R0V5bWzUNDL7m4="
   },
   "kjobwidgets": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kjobwidgets-6.5.0.tar.xz",
-    "hash": "sha256-Z8XasRka5oMNRSdRdn6UmRs0/q9CKPGKsELCwSCRCtg="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kjobwidgets-6.6.0.tar.xz",
+    "hash": "sha256-PI7M2J1BGLbs1hkQb5OpsVbfWJlGW4INS2XZaYE9tRU="
   },
   "knewstuff": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/knewstuff-6.5.0.tar.xz",
-    "hash": "sha256-gVWJpmC5pTofwYJouVkUY2EktvPzGTyUBOCVn4tzjHk="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/knewstuff-6.6.0.tar.xz",
+    "hash": "sha256-P5J1ZLRUwfwa7sBRdLj552MDtNmkWXnXayGIolvUcCU="
   },
   "knotifications": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/knotifications-6.5.0.tar.xz",
-    "hash": "sha256-PXPcaCF2E4y6mVtpVO6v3UUHCXMT8bIQKk1e2QWj7uY="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/knotifications-6.6.0.tar.xz",
+    "hash": "sha256-KBU9zjjrSI0iiUKi7Rl+V3ORB9sQAkSK1WvdW+EL9g0="
   },
   "knotifyconfig": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/knotifyconfig-6.5.0.tar.xz",
-    "hash": "sha256-+yrWv/tU5qBfq03IcYl76roDpG1C+ikLVu4fy7LuBZQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/knotifyconfig-6.6.0.tar.xz",
+    "hash": "sha256-4DL8jr03XNQG3+8wOOvUnXwdHefHm3ytTMzwAoUAbx8="
   },
   "kpackage": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kpackage-6.5.0.tar.xz",
-    "hash": "sha256-zzRSwXGREgR/mjvQCrLh5ZuntrT+YgpDU4hTCFCNt3M="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kpackage-6.6.0.tar.xz",
+    "hash": "sha256-EtdyQVhtwSuqOqLGW86+oxYEIWuRt22aqqvzcGc+ntI="
   },
   "kparts": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kparts-6.5.0.tar.xz",
-    "hash": "sha256-TrVBeyZ/d8FshUgvkZrftbdxSpUjl3HEqvv+uQ5KNx8="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kparts-6.6.0.tar.xz",
+    "hash": "sha256-1JTe92o6TC4ovJ1PiJ1tTZtkRRX/+2EWn0Kc57m7Isc="
   },
   "kpeople": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kpeople-6.5.0.tar.xz",
-    "hash": "sha256-ECzXrTJgsNEL0uwDMMg5gm6jJMXNhlgBY9g2TTNwpsI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kpeople-6.6.0.tar.xz",
+    "hash": "sha256-oPEAoyUZCFnHdU9qlMONB85g+J8w4NWN35lkHx8W4rA="
   },
   "kplotting": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kplotting-6.5.0.tar.xz",
-    "hash": "sha256-AhaXxNQgAvrUnbDSg1UqK0DoH5aHY9h7OtR+w/WA2UM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kplotting-6.6.0.tar.xz",
+    "hash": "sha256-knXdmc7bT9U6AJReRO1pS1onraQWBLKlSyvMW04qP3k="
   },
   "kpty": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kpty-6.5.0.tar.xz",
-    "hash": "sha256-3JNlukqDuUioMm8vddRtTeqDJ7wGte4hkDBsv4/fUkE="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kpty-6.6.0.tar.xz",
+    "hash": "sha256-Y6HeuVKEyP8vt3QEqBGD3XfZZFjQURC0aHQrOg91XmE="
   },
   "kquickcharts": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kquickcharts-6.5.0.tar.xz",
-    "hash": "sha256-xamlzCBv3SqGhUKEsIGxZXX2OLuyi2WAZWd7RH2MkAI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kquickcharts-6.6.0.tar.xz",
+    "hash": "sha256-2EQQCNYldjv3sgqLFoXQnNaUFsbORgN0PpPBb8U5ekc="
   },
   "krunner": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/krunner-6.5.0.tar.xz",
-    "hash": "sha256-VnSv7yP+Z0eqqLBsQFpTpOQPd7okU10ggNUSYCsDYDA="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/krunner-6.6.0.tar.xz",
+    "hash": "sha256-F9QgG+fOcSBx0p6VKP6v3CviA5GDShEMNYTMFCyfSxE="
   },
   "kservice": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kservice-6.5.0.tar.xz",
-    "hash": "sha256-SM3SBLyfuSgsN7a8wjZPfbwSQFdUfdtrFHGYi0ZM+L0="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kservice-6.6.0.tar.xz",
+    "hash": "sha256-ug1jI+/srwVWVbttndBy5/iJ0jlpyk/FVWW9qJmRAfQ="
   },
   "kstatusnotifieritem": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kstatusnotifieritem-6.5.0.tar.xz",
-    "hash": "sha256-Xe9eGoYthdDzJcTxlzlnvPj6lzU/4dNhocr7BnAZhAM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kstatusnotifieritem-6.6.0.tar.xz",
+    "hash": "sha256-8lIr0d4LAhYPeKrgFQxIqe0pkYaIT7mdCm+4BUnkCd0="
   },
   "ksvg": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/ksvg-6.5.0.tar.xz",
-    "hash": "sha256-riAkvU1+aVDJK1kk3s7V1VthAXSdY1eZsk/trGDLJs0="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/ksvg-6.6.0.tar.xz",
+    "hash": "sha256-/VdIZraHmAns/ST52Sx85RqtuRUn5R0ffGfeyGR9isY="
   },
   "ktexteditor": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/ktexteditor-6.5.0.tar.xz",
-    "hash": "sha256-m7uIdaaMa2J/OZnC2rL5H+FVcOKkPDsqqRSeW5jbuME="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/ktexteditor-6.6.0.tar.xz",
+    "hash": "sha256-mZGnj9XPaSlk2EIQuupHLs5WQ02ST55nVhuFf4tIx3c="
   },
   "ktexttemplate": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/ktexttemplate-6.5.0.tar.xz",
-    "hash": "sha256-KVo/h/8Irxf4NJb9ZrP2NJF7ysZGbHm+H0y2eG7LBMY="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/ktexttemplate-6.6.0.tar.xz",
+    "hash": "sha256-I2EadyTZzLU0y6ItyIiFdIzy7JA309zK1cxUo9S9uVQ="
   },
   "ktextwidgets": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/ktextwidgets-6.5.0.tar.xz",
-    "hash": "sha256-qZ3xxjSDHp0B9wQAnJUTeBCDNKQlitW2T2D1XlV3AhI="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/ktextwidgets-6.6.0.tar.xz",
+    "hash": "sha256-gF3/Mgt1piMW/lCqM+7bNVweLbNtALWMOfw2zmv9iYg="
   },
   "kunitconversion": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kunitconversion-6.5.0.tar.xz",
-    "hash": "sha256-x9UhQjx0Q9MFgD4vYG6N/1j6nhx8c7Cbzo3Thi6ZL+Q="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kunitconversion-6.6.0.tar.xz",
+    "hash": "sha256-qHTwk6PmTwjR034RQuF9eKESthPs5c+h90fdHSZ4n5E="
   },
   "kuserfeedback": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kuserfeedback-6.5.0.tar.xz",
-    "hash": "sha256-M0jS8puS5lUkm3UP13+1a8RRG6O6dDmb0/skQIIaKSo="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kuserfeedback-6.6.0.tar.xz",
+    "hash": "sha256-O7QiUWee3WQ8zcy8m6vK55C51Rud+u9t7ZtKw0rS31U="
   },
   "kwallet": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kwallet-6.5.0.tar.xz",
-    "hash": "sha256-nrnvUKEDGa/fjdurBrt2wF9D2NQJVIPy2O/tdS1dgVo="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kwallet-6.6.0.tar.xz",
+    "hash": "sha256-sxnMTPecwXluckb2G7xWu6Bwql7JlLMOEbH6poXOfVQ="
   },
   "kwidgetsaddons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kwidgetsaddons-6.5.0.tar.xz",
-    "hash": "sha256-zzq8xAphkYPH1GJdyWGgtlrlk8bEGv4KqkUOkLXQ/gk="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kwidgetsaddons-6.6.0.tar.xz",
+    "hash": "sha256-E3zFSdYvm8mhR9goHWFvRBX8WsNUHUjmbFy3mOcRH8M="
   },
   "kwindowsystem": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kwindowsystem-6.5.0.tar.xz",
-    "hash": "sha256-yq6G4WvybpGnIv3461iIIk98ds6HB0PaSlm8cA2HO8Y="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kwindowsystem-6.6.0.tar.xz",
+    "hash": "sha256-LHcevxopd3QwXfz3lCPbBoTaBmLqy5nldAsA8//jMuU="
   },
   "kxmlgui": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/kxmlgui-6.5.0.tar.xz",
-    "hash": "sha256-dVSd1Urns+C/AcbYLr4tzHlxla3iI7aYbd6daIxc2QM="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/kxmlgui-6.6.0.tar.xz",
+    "hash": "sha256-ZH/HUQ0zud6Rlv0sj29qEU3RhVnuIaq3z0f2h7iuBFI="
   },
   "modemmanager-qt": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/modemmanager-qt-6.5.0.tar.xz",
-    "hash": "sha256-dsKxjJxcXZw2AoKgMf6q6WYCkyLxneBQ2R05IHzVcXs="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/modemmanager-qt-6.6.0.tar.xz",
+    "hash": "sha256-6M/4coyD42OKqF0vg3ynXhxQMlYy9LZOXkGF0M1rBxs="
   },
   "networkmanager-qt": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/networkmanager-qt-6.5.0.tar.xz",
-    "hash": "sha256-ql8rMsgXjuic86THWwn5nvgb4y/22ZpCWu4XTFAwG2w="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/networkmanager-qt-6.6.0.tar.xz",
+    "hash": "sha256-Bjktcebgl1jLG0M9Ox3GZ8tZ3XqWs1EPIytcrf8zLkA="
   },
   "prison": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/prison-6.5.0.tar.xz",
-    "hash": "sha256-u8F9zPtxmIr0HnARC2Y1Mj4X2O1IwI9zgI+fIg+wZ7o="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/prison-6.6.0.tar.xz",
+    "hash": "sha256-2LrzMlLPK7Qx+ASMRZoKDEtyzmp8L15zJa0t98p0ulw="
   },
   "purpose": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/purpose-6.5.0.tar.xz",
-    "hash": "sha256-QPgKBKc39bedmYC6q9ylTIIEVrswrdBEeSVykcYqwnQ="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/purpose-6.6.0.tar.xz",
+    "hash": "sha256-0Cxww9Ei7aRznocW8FybtzcHUdBnMNjiPRz0Jm0AwtI="
   },
   "qqc2-desktop-style": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/qqc2-desktop-style-6.5.0.tar.xz",
-    "hash": "sha256-iIY4d1pMi7f4DhDoeP2SOIDHXyqm44eNUsEqd/PakyE="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/qqc2-desktop-style-6.6.0.tar.xz",
+    "hash": "sha256-qCNhp7IGuUp4Tum5GSdu9zP7aUcQoVBa+acdtwgy62I="
   },
   "solid": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/solid-6.5.0.tar.xz",
-    "hash": "sha256-6CN8bJYXvvS/X8dEYbt0F8pXr+FdT1SHjP6MgG5walw="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/solid-6.6.0.tar.xz",
+    "hash": "sha256-iPZ/NpxyCqoNNH7gknNoQzVQXE+Pr192hNGstyKUVfE="
   },
   "sonnet": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/sonnet-6.5.0.tar.xz",
-    "hash": "sha256-foa2+Ct5UcPoHOp195uveooPiE/LAk8CphU6Rno94ao="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/sonnet-6.6.0.tar.xz",
+    "hash": "sha256-L4pe8tUmSjGvaG76j+MTcoN+3FMX8xAzld04nDcjcxY="
   },
   "syndication": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/syndication-6.5.0.tar.xz",
-    "hash": "sha256-za/FHJJxsAFQuNY78lDW0ED3vIxWkHr2HcWaRMlsZ04="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/syndication-6.6.0.tar.xz",
+    "hash": "sha256-Yn5LMQuHIei0JuxUkvQDandW2Ykz0xhzg1K/3Qp4oNA="
   },
   "syntax-highlighting": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/syntax-highlighting-6.5.0.tar.xz",
-    "hash": "sha256-PhiD3VGjJn5WzTrOOGIAlKFa5tuuzdGNM7fU+i8Yw3g="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/syntax-highlighting-6.6.0.tar.xz",
+    "hash": "sha256-v5RtJgbvKTlJpRp0RvFQlU4veBk/9UYbSr0ZiTm58bY="
   },
   "threadweaver": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/frameworks/6.5/threadweaver-6.5.0.tar.xz",
-    "hash": "sha256-rnDQk2xDjr9KP3sqcI77nNMLWkFH2bcK5dRDfbsgveg="
+    "version": "6.6.0",
+    "url": "mirror://kde/stable/frameworks/6.6/threadweaver-6.6.0.tar.xz",
+    "hash": "sha256-GVVUiKvwWp1aFkHxZaZ9NH4jq30UxvlGT/z42yNwMXo="
   }
 }
\ No newline at end of file
