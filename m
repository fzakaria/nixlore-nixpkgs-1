From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Frameworks 6.12 -> 6.13
Date: Sun, 13 Apr 2025 09:08:17 +0000
Message-ID: <398306.patch.65000532a2b1@nixpkgs.nixlore.dev>
In-Reply-To: <398306@nixpkgs.nixlore.dev>
References: <398306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398306/commits/65000532a2b1fc7e765bc4d0f56ca4ce28d8640f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 1 file changed, 216 insertions(+), 216 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 6d69bb11ca55..7cc16f3efb7a 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/attica-6.12.0.tar.xz",
-    "hash": "sha256-UnV/+x6gHjvrdCUy9n0cy96aVi46/9YhRDvxPZN864I="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/attica-6.13.0.tar.xz",
+    "hash": "sha256-rMy3/2Lh5CH6pf/TgbQXd9DHv7omj64e2AK1GmvZioc="
   },
   "baloo": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/baloo-6.12.0.tar.xz",
-    "hash": "sha256-iYRPq5x5LfWioZ6DJC5Pxx/8X9UeGOKz2QY3cdUJa14="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/baloo-6.13.0.tar.xz",
+    "hash": "sha256-W0V02aSggL3JdekxvUEac4agwX/w1cV1HdJskgEBM/g="
   },
   "bluez-qt": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/bluez-qt-6.12.0.tar.xz",
-    "hash": "sha256-2KhM0zoTRTAUhzkcbcYl4ne1olRNc2Dl9u2gKjTMdVg="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/bluez-qt-6.13.0.tar.xz",
+    "hash": "sha256-GpmVSgqtcNMOe2DoC2czJTR0PsRVbr2yem9AtvEUkUI="
   },
   "breeze-icons": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/breeze-icons-6.12.0.tar.xz",
-    "hash": "sha256-Gvl5pnwFOfJ6j8v/lzyRJFWEv7Jg3WTCBrxpFXXLtmg="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/breeze-icons-6.13.0.tar.xz",
+    "hash": "sha256-dtoFRILAuX4K5ouUqsqRmMUAKI3teLNL2ws8uIxHO10="
   },
   "extra-cmake-modules": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/extra-cmake-modules-6.12.0.tar.xz",
-    "hash": "sha256-5U6HNl4ZPIBpZulpgyC96BmBIZV0ch/xlwqYFjyO1aA="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/extra-cmake-modules-6.13.0.tar.xz",
+    "hash": "sha256-cAYBfADIF/9MBWmVFG0nF5HRSHo5jTnqbKwc1ZqL9AI="
   },
   "frameworkintegration": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/frameworkintegration-6.12.0.tar.xz",
-    "hash": "sha256-mw1qoaUUkzMd4S5I4JHbHVTu9BEgx88+qLpn3/jtPEE="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/frameworkintegration-6.13.0.tar.xz",
+    "hash": "sha256-GCuRHJoI3piQwkJ+ihz8ICtK4FrqN8bZOaRJv6mH8x8="
   },
   "kapidox": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kapidox-6.12.0.tar.xz",
-    "hash": "sha256-N+BjcFYUHNw6c353PSyq4yN9ExQGvrAJYMEI6OYWBpg="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kapidox-6.13.0.tar.xz",
+    "hash": "sha256-820HphMbOUf0yMX4XapiDpI2sF/R5kpe7Hrxo5LLNjE="
   },
   "karchive": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/karchive-6.12.0.tar.xz",
-    "hash": "sha256-kKU5fV3zqQSGtNfvrqspgptjqHeyXiPln18S9DH4KQQ="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/karchive-6.13.0.tar.xz",
+    "hash": "sha256-PJtdzzq9/idh4hU9cNnWZ/H/D9L2yArdunVJ2pVPzJA="
   },
   "kauth": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kauth-6.12.0.tar.xz",
-    "hash": "sha256-BM9PHC0ezet4z9mG4h1Iq1May+aUIPNDIH3Wbaj/nZM="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kauth-6.13.0.tar.xz",
+    "hash": "sha256-ozvweCjYjPSZyL/nF/Avfiidz09YuPOq6eL5VhWo2NY="
   },
   "kbookmarks": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kbookmarks-6.12.0.tar.xz",
-    "hash": "sha256-G27cIKenl/4qGQ1aeKO20PRtHnsbLIFkbeMXa/dPjjo="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kbookmarks-6.13.0.tar.xz",
+    "hash": "sha256-ax1T1I46jS2vgzXxBcM4n5lwi+Rv98wC3uXVkOZtstI="
   },
   "kcalendarcore": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcalendarcore-6.12.0.tar.xz",
-    "hash": "sha256-+HD6Tjn5HgT55o8qPrD0lHmEYAW7DNQYA8khD16V4lE="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcalendarcore-6.13.0.tar.xz",
+    "hash": "sha256-4VBKhR85+/m+rAXWIspG671unysRBuccXUu/fKf6H0E="
   },
   "kcmutils": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcmutils-6.12.0.tar.xz",
-    "hash": "sha256-eqzS8G8POTYx/AWBiLkq1Vkphx6Tqi6j3iqdCzWjasc="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcmutils-6.13.0.tar.xz",
+    "hash": "sha256-EfAyO4250hUXlirw/7vvW6P5PA8RmIHe0IvpQA3BXI8="
   },
   "kcodecs": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcodecs-6.12.0.tar.xz",
-    "hash": "sha256-blhSlUqeg3UONG+GA+gUYBDNyNfVRKXl1etG2TyUqRE="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcodecs-6.13.0.tar.xz",
+    "hash": "sha256-3d3gXZcNAmrmorMeNVlTIQf03mDybX2HpFczF24SIII="
   },
   "kcolorscheme": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcolorscheme-6.12.0.tar.xz",
-    "hash": "sha256-9CJpmce5ydqN6e2eMXT8pJ94ZNoNodC8lmjERI9mdRI="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcolorscheme-6.13.0.tar.xz",
+    "hash": "sha256-irilZ724uD9kgkrT1EkHfsuS9zAkMU9V7qt3d9kSnt8="
   },
   "kcompletion": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcompletion-6.12.0.tar.xz",
-    "hash": "sha256-jNMReVtdFcB7IbNsESTOTxqgoYo6A//ylgjkyt0JGpw="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcompletion-6.13.0.tar.xz",
+    "hash": "sha256-VVzqytv9kaBZ3t49nwapOThY/eoStVhBNa1BOaKnkQo="
   },
   "kconfig": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kconfig-6.12.0.tar.xz",
-    "hash": "sha256-A9HQkFTWRsZ/yqnx+lMVeBGtB+9Ao4ufTgtSrjFzsb8="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kconfig-6.13.0.tar.xz",
+    "hash": "sha256-LsZsmWKI30cvzDq6UFQOJm+2IY1g0456SkRdSxk/lEU="
   },
   "kconfigwidgets": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kconfigwidgets-6.12.0.tar.xz",
-    "hash": "sha256-ZtpiyQtrBuW+xo5pH3DJwwL+TcX9TeUANZV9p/Ro0mY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kconfigwidgets-6.13.0.tar.xz",
+    "hash": "sha256-xd9V1zsRb+VmhjzDuQvU7f1cSYnxIez9jgwffI5ANlo="
   },
   "kcontacts": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcontacts-6.12.0.tar.xz",
-    "hash": "sha256-TI4LdCAcSDiM7c/7djen9Gt1r+ao8IggappEGNQ/KoA="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcontacts-6.13.0.tar.xz",
+    "hash": "sha256-w/OJ+eQfKq6+XGssb7wzkn9kQjyyTMJA9h6T28BXUG8="
   },
   "kcoreaddons": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcoreaddons-6.12.0.tar.xz",
-    "hash": "sha256-ezfo1OGFvN2L/RZsc59628sHMM3xQNZKMI97lrGEVzY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcoreaddons-6.13.0.tar.xz",
+    "hash": "sha256-oRC8MwPFQfusPi06qTwuslQTBV3iRjSmkDQhD23929s="
   },
   "kcrash": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kcrash-6.12.0.tar.xz",
-    "hash": "sha256-wLlhENJfqjVYesSvMM0eOoASEz/KwSJ26LJZd82bhKQ="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kcrash-6.13.0.tar.xz",
+    "hash": "sha256-Ji4prbpEXT0AslBD5TwCPzKix93hFxHCpIPDU21XuV8="
   },
   "kdav": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdav-6.12.0.tar.xz",
-    "hash": "sha256-sHPWBCvxRIAcFrPBnhuKKoGDuJOTl6w86qQ9IGhDML4="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdav-6.13.0.tar.xz",
+    "hash": "sha256-12fo9RWNf0wfWI8XKGF3FFiA2Az7LiFfVUpsgg+GsNk="
   },
   "kdbusaddons": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdbusaddons-6.12.0.tar.xz",
-    "hash": "sha256-wjbHCSK5ZAp9/jrIELDXQ1Vd9K65RTZ15WpEnuwexSE="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdbusaddons-6.13.0.tar.xz",
+    "hash": "sha256-my8WBFo4sNsU0ZRqPfVSrtRe2smB5b/2n8l1Kryxf54="
   },
   "kdeclarative": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdeclarative-6.12.0.tar.xz",
-    "hash": "sha256-thIfcgM7Nh9AjecSX2H0DPFOnGxU6rlcRtquAoEuc7A="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdeclarative-6.13.0.tar.xz",
+    "hash": "sha256-6CjjYz2PBv69a7HK9dyYMhjofJ+1qxJZQptnb5awoyg="
   },
   "kded": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kded-6.12.0.tar.xz",
-    "hash": "sha256-YBrJZL2EFFbRyu/pWwSj3wVcqFg9dTNTpVtHpt+2g+g="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kded-6.13.0.tar.xz",
+    "hash": "sha256-cHWkLQcMQksIODzrAedms0lXvjfP201xNs29+ECTH7g="
   },
   "kdesu": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdesu-6.12.0.tar.xz",
-    "hash": "sha256-wZ2Nz0x0rXTilAOj79FmIIZF7c7xQpdf+t87Icwi508="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdesu-6.13.0.tar.xz",
+    "hash": "sha256-a+keshkSuyUh9OTxkmdjnDvtM6td0J958nni+Uw4CmI="
   },
   "kdnssd": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdnssd-6.12.0.tar.xz",
-    "hash": "sha256-q7RTjqVsff6e2gYzii3TuA9HMmODpsWiPyoJrV+svpg="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdnssd-6.13.0.tar.xz",
+    "hash": "sha256-49Jd+qOIbf9IUeW4j2Uva8bo6HGHCL2AukmHUUGQfoI="
   },
   "kdoctools": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kdoctools-6.12.0.tar.xz",
-    "hash": "sha256-DHLfRaYkeMKvELglXswYunnkEI/0spChNoHjU89cfhc="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kdoctools-6.13.0.tar.xz",
+    "hash": "sha256-tcXAJdJpyDlHfz8mTAl68HTnPysHrRqGgzZ/OV0qyq0="
   },
   "kfilemetadata": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kfilemetadata-6.12.0.tar.xz",
-    "hash": "sha256-X7OaNwUVQxfu/3i366d2tRpEY0oSFrYOvn9i7METGPc="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kfilemetadata-6.13.0.tar.xz",
+    "hash": "sha256-CQ/NBVd815QOcHL8+IVfGn8Hb/Ca4zl7v6QGgd6kvp4="
   },
   "kglobalaccel": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kglobalaccel-6.12.0.tar.xz",
-    "hash": "sha256-HF5+TZtoYus2ofbCP9n/9LS88LT610C65cpY4VyEB/Q="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kglobalaccel-6.13.0.tar.xz",
+    "hash": "sha256-mVTxaozyV/RWnP27ZKhCz1N/4vr2tPqP4Y9idE7+lrA="
   },
   "kguiaddons": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kguiaddons-6.12.0.tar.xz",
-    "hash": "sha256-45SCbK3hxdlJEWbzo/TQw9YlvycQY1JnigbS7FNkxTI="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kguiaddons-6.13.0.tar.xz",
+    "hash": "sha256-koCg8E8puOT/q+PJQmIeLGCSvcADejq54LmeXqVohL8="
   },
   "kholidays": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kholidays-6.12.0.tar.xz",
-    "hash": "sha256-aYx3RO0ExdOVlgtPTIwHz196KBy5zsaL8w/beEFVA8M="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kholidays-6.13.0.tar.xz",
+    "hash": "sha256-N9Kur7LHaV923cCY0HZG639loDrufItf7Qq3xO8mR3U="
   },
   "ki18n": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/ki18n-6.12.0.tar.xz",
-    "hash": "sha256-zRrbzeG637esiUXDwKmvwCsu1kLHaddOG8twoC0HDcU="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/ki18n-6.13.0.tar.xz",
+    "hash": "sha256-AIwKMiNdwqfTqi+pqYpUDxtLr2q179FIOaEf2m50ahQ="
   },
   "kiconthemes": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kiconthemes-6.12.0.tar.xz",
-    "hash": "sha256-VLG18oORYtmAhzMocWswzwj5D9B5rYVMwJh4rZs3bs8="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kiconthemes-6.13.0.tar.xz",
+    "hash": "sha256-oyeMXSnC/bDvXdcqDV+bWnXAcmYwJuHk/bsn9Rv6WqE="
   },
   "kidletime": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kidletime-6.12.0.tar.xz",
-    "hash": "sha256-2KiIqMgDMU66l63yDkj51ZYExIC7A0KLfugycBAPpsM="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kidletime-6.13.0.tar.xz",
+    "hash": "sha256-7hfT983VBzkODpupaJa33PqgCOOFqdtCMge8PuI25tw="
   },
   "kimageformats": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kimageformats-6.12.0.tar.xz",
-    "hash": "sha256-ye/zCJlTC2GT7nhVtFLwc7C2tvkyVRYZXAhDlc3O2jY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kimageformats-6.13.0.tar.xz",
+    "hash": "sha256-jKzpLcSc4krYZbMdG/suqy189VBUJmD50qFtvptH804="
   },
   "kio": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kio-6.12.0.tar.xz",
-    "hash": "sha256-FYHk+IV1DwijE0+tR7gelTVW4/yUAok5tH/64KtDLu4="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kio-6.13.0.tar.xz",
+    "hash": "sha256-QxVS0LdA81fE233i4o3PDsKOK/sEGgQtpXCK4m7CogM="
   },
   "kirigami": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kirigami-6.12.0.tar.xz",
-    "hash": "sha256-0Xfq4YqtNub0HTBxBORaj8xo2xR9uzM/bdsXiihGTnw="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kirigami-6.13.0.tar.xz",
+    "hash": "sha256-3Vqhtbj7xOtzEieFGvfKnKodyqwNyZQh29PQ1Y2Ygyk="
   },
   "kitemmodels": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kitemmodels-6.12.0.tar.xz",
-    "hash": "sha256-YmiDEQgrasoiYReBC8OZGwy5UVjexNTIANcKmb3P38g="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kitemmodels-6.13.0.tar.xz",
+    "hash": "sha256-QWxHkumRjE+Qnh2tj751UftWFwPALU4AAbNy3x+rWOY="
   },
   "kitemviews": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kitemviews-6.12.0.tar.xz",
-    "hash": "sha256-+NX/Lk5SNLzo7VaInYs9fpRVTsi0Djl9LprC/8EX49M="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kitemviews-6.13.0.tar.xz",
+    "hash": "sha256-4N6Mn6K6onvear04R7bV9MtUrs6rNDbGT4mlD+HZaV0="
   },
   "kjobwidgets": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kjobwidgets-6.12.0.tar.xz",
-    "hash": "sha256-7D4xSYwUCylvXkQuJSCCNDfybLYtcYbxFhN9GbvLnxI="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kjobwidgets-6.13.0.tar.xz",
+    "hash": "sha256-aPg4gSxDBCEsDSVhHEJRwnqHYIhbPbIt+pCTVcVzuJU="
   },
   "knewstuff": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/knewstuff-6.12.0.tar.xz",
-    "hash": "sha256-8LzKZsJn26M1499esImuQMVmgKfThRdrxE2VHe+j0Ck="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/knewstuff-6.13.0.tar.xz",
+    "hash": "sha256-M4hzzsoFk/A6dgcy5PjQ/RuwWfIbfe3N4T9eWUIm15g="
   },
   "knotifications": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/knotifications-6.12.0.tar.xz",
-    "hash": "sha256-0oJUc7zE93QjtSZqW5LoGKmpix1nKxwp2PI33RHpkCY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/knotifications-6.13.0.tar.xz",
+    "hash": "sha256-0rEvHUroD3ALyHQRLs7pmx5EQ4xJuyqKd860xwVp+d0="
   },
   "knotifyconfig": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/knotifyconfig-6.12.0.tar.xz",
-    "hash": "sha256-U0SPmB0WVuQjNSoBcj3iq5k+W7o5pz9t5CLrTestqqs="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/knotifyconfig-6.13.0.tar.xz",
+    "hash": "sha256-q5s56/wd6C+Kq8OkQa/tcwICoz1ygoMI6tyBIy74ObQ="
   },
   "kpackage": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kpackage-6.12.0.tar.xz",
-    "hash": "sha256-qNZQX6alO/3MMfqPKtCpIm7J+vq8DAEgSQ++trAX+0o="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kpackage-6.13.0.tar.xz",
+    "hash": "sha256-piJpSqcj15t7SYjLK8UfhdIPyq/uAg90HuUgU9yFZIo="
   },
   "kparts": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kparts-6.12.0.tar.xz",
-    "hash": "sha256-uJeqMkED75dM5ROVVHP+Zf6uq6Td+Z+0zIZ3IRT6kww="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kparts-6.13.0.tar.xz",
+    "hash": "sha256-yNM2+rTTewlryfD/8tCm7yU5QFm8h/ypOwDqaynjPfQ="
   },
   "kpeople": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kpeople-6.12.0.tar.xz",
-    "hash": "sha256-pD3d54MlDX+1nT3814DPJ6t+QCj2snwDVR/Rei0xV+Y="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kpeople-6.13.0.tar.xz",
+    "hash": "sha256-OuwcoRHvIceScXCgDSDpcbWxlbGah98Yo65cuWh8+AQ="
   },
   "kplotting": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kplotting-6.12.0.tar.xz",
-    "hash": "sha256-RidBrgpxcNRT1KqT2BP/nQ7XDL42OIhVY3rpWxsRy/4="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kplotting-6.13.0.tar.xz",
+    "hash": "sha256-kYtW+dCsZ318Tr4/EknatcfUav2KKPlAdRZV+8STWRY="
   },
   "kpty": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kpty-6.12.0.tar.xz",
-    "hash": "sha256-hOcTzPYwyRo1HMrj2Vw7hXtn5Eb8SRpioBPcEBlPgDo="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kpty-6.13.0.tar.xz",
+    "hash": "sha256-r6j6jFeb0spLDMzGlCf5A1+n12zv4lhjnsF9lmqkNRM="
   },
   "kquickcharts": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kquickcharts-6.12.0.tar.xz",
-    "hash": "sha256-4zE7TcXiYBQloQPW9wzmHeoDQP6qBdH9mb9EU70d43o="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kquickcharts-6.13.0.tar.xz",
+    "hash": "sha256-vOB+laRg9EyxpRkalv2yLa/uaB8J2+0o/nUI4zIZ6gs="
   },
   "krunner": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/krunner-6.12.0.tar.xz",
-    "hash": "sha256-zgzjKC/J0fgRp7TEz7AV57n82NbKytlF6KOHV3E71Rs="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/krunner-6.13.0.tar.xz",
+    "hash": "sha256-XeF3Wm5drztygQ+biq/e6WXRS/Zwhkrq3kR45Q8E9Ts="
   },
   "kservice": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kservice-6.12.0.tar.xz",
-    "hash": "sha256-lTO5OpUE3fLx6OaWvPraDDeRAZ7o6M++4E2dHRS2uWQ="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kservice-6.13.0.tar.xz",
+    "hash": "sha256-ZdlUL3KdML49zBKqLr61AjjOTTCoUHdfmwBrm58cHNU="
   },
   "kstatusnotifieritem": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kstatusnotifieritem-6.12.0.tar.xz",
-    "hash": "sha256-Ww57IEktvZ1XQruv1vhXfcaCSAphXhll88U3QeaE/D0="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kstatusnotifieritem-6.13.0.tar.xz",
+    "hash": "sha256-7Th/3uPctbw/qVbva7mb0tTA7VbuXi8diauusMC03po="
   },
   "ksvg": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/ksvg-6.12.0.tar.xz",
-    "hash": "sha256-dAfNrJ8f43cK2oig4UuKx9+sbfE3FFAeHXGz0PBFanc="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/ksvg-6.13.0.tar.xz",
+    "hash": "sha256-m/DSp2JlV7Q8UIIbq30ZYKc/jrmB6okqZMtKESd+0ks="
   },
   "ktexteditor": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/ktexteditor-6.12.0.tar.xz",
-    "hash": "sha256-1dIepl+chKm9o/utPY33DHaSTZ1WGCIGnuuc6GKSSj8="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/ktexteditor-6.13.0.tar.xz",
+    "hash": "sha256-fBLvBh9FvcO17MXA7skInNZSHEmSF94HonPcZf3Xx88="
   },
   "ktexttemplate": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/ktexttemplate-6.12.0.tar.xz",
-    "hash": "sha256-n//X9skwmy/KOXz+29tV3tM+So5UOODc6/M7b5UAaZw="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/ktexttemplate-6.13.0.tar.xz",
+    "hash": "sha256-QFDOdt44rLgQTYwLbn7LOL8o/01lSZ7JEfsxbzg/ktk="
   },
   "ktextwidgets": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/ktextwidgets-6.12.0.tar.xz",
-    "hash": "sha256-aY4r5/xv0ntKpMGSoasLCrwIEhY5d1xP9PS0yB2PBB0="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/ktextwidgets-6.13.0.tar.xz",
+    "hash": "sha256-H/Kb8Cskfwn/qq/kV48Jd7UcQrZ+74T921Z33X0e3y4="
   },
   "kunitconversion": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kunitconversion-6.12.0.tar.xz",
-    "hash": "sha256-4pikWf+YHcgFKSBmBPpZkcJrzxnSiRdxaMOdubvA4II="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kunitconversion-6.13.0.tar.xz",
+    "hash": "sha256-II8DfoCJ+ZnguwqvhVcbOi00HNjkDBEbNerZ0mEAF+o="
   },
   "kuserfeedback": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kuserfeedback-6.12.0.tar.xz",
-    "hash": "sha256-b0VTezJ02Zw9Ubtc407++bVqZqhgkApjigbmZIsTMCw="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kuserfeedback-6.13.0.tar.xz",
+    "hash": "sha256-SMGGSC/npvEBen5Qs6Fv18EMEPf5Y8APMsYbsHNAS5o="
   },
   "kwallet": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kwallet-6.12.0.tar.xz",
-    "hash": "sha256-0j5/29pmZJBGK7v9UIeSTtRRtw3P9vpMmtNU257VrQA="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kwallet-6.13.0.tar.xz",
+    "hash": "sha256-Gm/yzPZgpDO9prAKyHN5bctGvSRDeH/PX75MQzyoyzY="
   },
   "kwidgetsaddons": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kwidgetsaddons-6.12.0.tar.xz",
-    "hash": "sha256-As5grIui5xcYBxX3+3CwJNMMQ2+C+rbOGlRGlqnwwc0="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kwidgetsaddons-6.13.0.tar.xz",
+    "hash": "sha256-oVOIKZlzGfivAETteuhPebThjPKzLKzU/cR0i48cdAY="
   },
   "kwindowsystem": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kwindowsystem-6.12.0.tar.xz",
-    "hash": "sha256-bn8Oob1bGw+B94X/D93rlDIiOC8cEbUgH2m2xidjtvY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kwindowsystem-6.13.0.tar.xz",
+    "hash": "sha256-T6g0JPOal9f+eEUz0q1NSWn/h40mQ43ancAOMHRZWaw="
   },
   "kxmlgui": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/kxmlgui-6.12.0.tar.xz",
-    "hash": "sha256-PDCkTj1Rdt42r1a2wp2GQT/VjGOGZ5xiIqpNC0bQ2Iw="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/kxmlgui-6.13.0.tar.xz",
+    "hash": "sha256-4QZILTuxX3r97rVULg8PPKJrm1xjdKA8oYFT1dJ1DeY="
   },
   "modemmanager-qt": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/modemmanager-qt-6.12.0.tar.xz",
-    "hash": "sha256-HuUSPviznfy9zwTTEvAjS4Z2vNwO+sI8RiPAqJYvTto="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/modemmanager-qt-6.13.0.tar.xz",
+    "hash": "sha256-Je/TMsFq+PWNwzXowlnsPBOz5en0wq6tuH7KVi0029A="
   },
   "networkmanager-qt": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/networkmanager-qt-6.12.0.tar.xz",
-    "hash": "sha256-s7Asg2PqptULmHgOiSLDWgck0lT1sVYYe9oyD/gHqc0="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/networkmanager-qt-6.13.0.tar.xz",
+    "hash": "sha256-mp41laG5gWsnN7BBa52St24rDKCYnQ72WpXl+JWsNsE="
   },
   "prison": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/prison-6.12.0.tar.xz",
-    "hash": "sha256-AABM15tQ2zxDl/apKKvrnB3MNI3NQ3sVjFfa2uhshoE="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/prison-6.13.0.tar.xz",
+    "hash": "sha256-I8RuKJwn8drLDIMRer3GIbXAv+q0XNGHRksAaPcAA+E="
   },
   "purpose": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/purpose-6.12.0.tar.xz",
-    "hash": "sha256-r46HaFgvNXwI86F3Z0f0xKLFqMx9pVoK9WfOX1OtBg0="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/purpose-6.13.0.tar.xz",
+    "hash": "sha256-K6t0kHUFvulfqs3JyT6KlLKrM2Ual9KufWP9SD9Fgyc="
   },
   "qqc2-desktop-style": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/qqc2-desktop-style-6.12.0.tar.xz",
-    "hash": "sha256-j7jay+aPaPly3bHM7vFbnXDX5R7yBKbyX4MpgQyoliQ="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/qqc2-desktop-style-6.13.0.tar.xz",
+    "hash": "sha256-qKWozjQ+p3yx0LMAwS6GgpyRPgNsb/itXSG4+WIYQmo="
   },
   "solid": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/solid-6.12.0.tar.xz",
-    "hash": "sha256-S9lrOUcjvlM6MEBIBL5Avkld+uBaRDDAESI9YD19hmY="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/solid-6.13.0.tar.xz",
+    "hash": "sha256-VBnxGKmkXVx2qOK3G9K+Ox37UxP8JkSEu7ocLkRkBR8="
   },
   "sonnet": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/sonnet-6.12.0.tar.xz",
-    "hash": "sha256-vuzKUsuVoEp6BDeAKWWVBesXoL1N/wkV1+XhyKO3XNI="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/sonnet-6.13.0.tar.xz",
+    "hash": "sha256-1HRlqdYjJXz7AZLDpNwkczSQqolSMQQi5ALYKK1GHu4="
   },
   "syndication": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/syndication-6.12.0.tar.xz",
-    "hash": "sha256-vH0CgitnBfkxLsoR8vHE3aTuE3+JgYV1TpoXHkKORyA="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/syndication-6.13.0.tar.xz",
+    "hash": "sha256-H+B6WBcFZZdT+ZWn7gmXe/UosCCmWXg0m5cihi2gj7c="
   },
   "syntax-highlighting": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/syntax-highlighting-6.12.0.tar.xz",
-    "hash": "sha256-VkSvkAvqQNTaWo+eH7VzACMGrp4oSkOuU0LRphgQ5Is="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/syntax-highlighting-6.13.0.tar.xz",
+    "hash": "sha256-1vGbuIbW4cclHYE0l/FOzJ2sQTJTdk62Go86g2gGRQ0="
   },
   "threadweaver": {
-    "version": "6.12.0",
-    "url": "mirror://kde/stable/frameworks/6.12/threadweaver-6.12.0.tar.xz",
-    "hash": "sha256-7Hf7r7vZpr7wSOV+C9ZJmbHBezG0PVmjxamBqxjy4b4="
+    "version": "6.13.0",
+    "url": "mirror://kde/stable/frameworks/6.13/threadweaver-6.13.0.tar.xz",
+    "hash": "sha256-ZKFi9J/SUmPdmSs+cIVLens7zRURS7ZwlbtRPECX45o="
   }
 }
\ No newline at end of file
