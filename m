From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] kdePackages: Frameworks 6.11 -> 6.12
Date: Thu, 20 Mar 2025 20:36:59 +0000
Message-ID: <391655.patch.a5acaa0bfc98@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/a5acaa0bfc98ed0f60467c84e55f9524fcc0661d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 1 file changed, 216 insertions(+), 216 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index f7d897c97d65..6d69bb11ca55 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/attica-6.11.0.tar.xz",
-    "hash": "sha256-57fAPXZWpZcOAtYcP40nYLLD2kbT9kZL/CVKczsmP7M="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/attica-6.12.0.tar.xz",
+    "hash": "sha256-UnV/+x6gHjvrdCUy9n0cy96aVi46/9YhRDvxPZN864I="
   },
   "baloo": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/baloo-6.11.0.tar.xz",
-    "hash": "sha256-u4fUBTSgDMNj0p49fQ83qdzdDYMdsaV7v4uOOVUHVgo="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/baloo-6.12.0.tar.xz",
+    "hash": "sha256-iYRPq5x5LfWioZ6DJC5Pxx/8X9UeGOKz2QY3cdUJa14="
   },
   "bluez-qt": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/bluez-qt-6.11.0.tar.xz",
-    "hash": "sha256-k4ELpwp8rAQ7InsjrGqQfFL6L4qpDOtKz+jW1Gt+ros="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/bluez-qt-6.12.0.tar.xz",
+    "hash": "sha256-2KhM0zoTRTAUhzkcbcYl4ne1olRNc2Dl9u2gKjTMdVg="
   },
   "breeze-icons": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/breeze-icons-6.11.0.tar.xz",
-    "hash": "sha256-+c2ewbakERRny6Mafu1Q7l8DhG+x9cMrOr2/aId/ik4="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/breeze-icons-6.12.0.tar.xz",
+    "hash": "sha256-Gvl5pnwFOfJ6j8v/lzyRJFWEv7Jg3WTCBrxpFXXLtmg="
   },
   "extra-cmake-modules": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/extra-cmake-modules-6.11.0.tar.xz",
-    "hash": "sha256-af2rXw/t+3PRrM/1AS1RC0huHddccR6SWmkSo+cYFLA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/extra-cmake-modules-6.12.0.tar.xz",
+    "hash": "sha256-5U6HNl4ZPIBpZulpgyC96BmBIZV0ch/xlwqYFjyO1aA="
   },
   "frameworkintegration": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/frameworkintegration-6.11.0.tar.xz",
-    "hash": "sha256-p0R6WHBAKERjhGpHngG32CHIm187hoPLs2f1aM6oH7I="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/frameworkintegration-6.12.0.tar.xz",
+    "hash": "sha256-mw1qoaUUkzMd4S5I4JHbHVTu9BEgx88+qLpn3/jtPEE="
   },
   "kapidox": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kapidox-6.11.0.tar.xz",
-    "hash": "sha256-o/kGK+5XNMjkUG2AoVkbnRKJpwFx0Q9N6dqIdRbetLw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kapidox-6.12.0.tar.xz",
+    "hash": "sha256-N+BjcFYUHNw6c353PSyq4yN9ExQGvrAJYMEI6OYWBpg="
   },
   "karchive": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/karchive-6.11.0.tar.xz",
-    "hash": "sha256-EvxKxTWR+x3YHWxSQ7kAptSAZlWSY/xm6y9Jlc6544A="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/karchive-6.12.0.tar.xz",
+    "hash": "sha256-kKU5fV3zqQSGtNfvrqspgptjqHeyXiPln18S9DH4KQQ="
   },
   "kauth": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kauth-6.11.0.tar.xz",
-    "hash": "sha256-R5Zg6r6XGYwx8iihgnG8c5sjSUPGjpU4PDYag1ExF5s="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kauth-6.12.0.tar.xz",
+    "hash": "sha256-BM9PHC0ezet4z9mG4h1Iq1May+aUIPNDIH3Wbaj/nZM="
   },
   "kbookmarks": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kbookmarks-6.11.0.tar.xz",
-    "hash": "sha256-tcZ3RTxwMUue7MABGnMQPwReq8lLxfLyI7WXl4DIAcc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kbookmarks-6.12.0.tar.xz",
+    "hash": "sha256-G27cIKenl/4qGQ1aeKO20PRtHnsbLIFkbeMXa/dPjjo="
   },
   "kcalendarcore": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcalendarcore-6.11.0.tar.xz",
-    "hash": "sha256-6iYTJNG4DvR4a4bPhr+jLDMqoDV7BbopmxP1S+aac4A="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcalendarcore-6.12.0.tar.xz",
+    "hash": "sha256-+HD6Tjn5HgT55o8qPrD0lHmEYAW7DNQYA8khD16V4lE="
   },
   "kcmutils": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcmutils-6.11.0.tar.xz",
-    "hash": "sha256-ZNLFzYFlGJwtdBu1Q6q3K1vI21xUDKTojC+ND5PneZA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcmutils-6.12.0.tar.xz",
+    "hash": "sha256-eqzS8G8POTYx/AWBiLkq1Vkphx6Tqi6j3iqdCzWjasc="
   },
   "kcodecs": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcodecs-6.11.0.tar.xz",
-    "hash": "sha256-+93EN7qZadiWNbdfDvfkHJJcYcZNrB//AIwukTgTn+Q="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcodecs-6.12.0.tar.xz",
+    "hash": "sha256-blhSlUqeg3UONG+GA+gUYBDNyNfVRKXl1etG2TyUqRE="
   },
   "kcolorscheme": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcolorscheme-6.11.0.tar.xz",
-    "hash": "sha256-iye924MPAXP0SumqwFITV5kJuF+mlqKHGy7hHLI5vMg="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcolorscheme-6.12.0.tar.xz",
+    "hash": "sha256-9CJpmce5ydqN6e2eMXT8pJ94ZNoNodC8lmjERI9mdRI="
   },
   "kcompletion": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcompletion-6.11.0.tar.xz",
-    "hash": "sha256-yBK2DeRTDeMAORbkX7qxIcX59XbiQwqyzfDj5MkEGFI="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcompletion-6.12.0.tar.xz",
+    "hash": "sha256-jNMReVtdFcB7IbNsESTOTxqgoYo6A//ylgjkyt0JGpw="
   },
   "kconfig": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kconfig-6.11.0.tar.xz",
-    "hash": "sha256-xxByqvJ3EpW1kfxi1PtlfO+zjfKfJA75xxIIVLQtD38="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kconfig-6.12.0.tar.xz",
+    "hash": "sha256-A9HQkFTWRsZ/yqnx+lMVeBGtB+9Ao4ufTgtSrjFzsb8="
   },
   "kconfigwidgets": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kconfigwidgets-6.11.0.tar.xz",
-    "hash": "sha256-KKG7ElFh/pqw2/qJlDNRLpKGab4xzhSfolGRokpQJCo="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kconfigwidgets-6.12.0.tar.xz",
+    "hash": "sha256-ZtpiyQtrBuW+xo5pH3DJwwL+TcX9TeUANZV9p/Ro0mY="
   },
   "kcontacts": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcontacts-6.11.0.tar.xz",
-    "hash": "sha256-LwzSazK9utFLbl8+/5niOu3yQl6ssNTW9Eck3ObiZWI="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcontacts-6.12.0.tar.xz",
+    "hash": "sha256-TI4LdCAcSDiM7c/7djen9Gt1r+ao8IggappEGNQ/KoA="
   },
   "kcoreaddons": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcoreaddons-6.11.0.tar.xz",
-    "hash": "sha256-/2kcbgkzST6j6MSgukH6Rs7XuTlObzXvne40nM/MOjk="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcoreaddons-6.12.0.tar.xz",
+    "hash": "sha256-ezfo1OGFvN2L/RZsc59628sHMM3xQNZKMI97lrGEVzY="
   },
   "kcrash": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kcrash-6.11.0.tar.xz",
-    "hash": "sha256-uhPp9d0rQBJdXWHSm2EttjgzFdwPUQzB8OM7tsmwrok="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kcrash-6.12.0.tar.xz",
+    "hash": "sha256-wLlhENJfqjVYesSvMM0eOoASEz/KwSJ26LJZd82bhKQ="
   },
   "kdav": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdav-6.11.0.tar.xz",
-    "hash": "sha256-nKVYbmcvVkOYjc1gS2oDD1mz1eePHPNyXy5PJXhSNA4="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdav-6.12.0.tar.xz",
+    "hash": "sha256-sHPWBCvxRIAcFrPBnhuKKoGDuJOTl6w86qQ9IGhDML4="
   },
   "kdbusaddons": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdbusaddons-6.11.0.tar.xz",
-    "hash": "sha256-YuDzsEh+8atyn8hby1SYyUSeC3T+gEl3lDQVi7ixKoc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdbusaddons-6.12.0.tar.xz",
+    "hash": "sha256-wjbHCSK5ZAp9/jrIELDXQ1Vd9K65RTZ15WpEnuwexSE="
   },
   "kdeclarative": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdeclarative-6.11.0.tar.xz",
-    "hash": "sha256-augRNnvLyBkPil0u85qObHKHHEHsJuKksMODJKPoWWs="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdeclarative-6.12.0.tar.xz",
+    "hash": "sha256-thIfcgM7Nh9AjecSX2H0DPFOnGxU6rlcRtquAoEuc7A="
   },
   "kded": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kded-6.11.0.tar.xz",
-    "hash": "sha256-VcmSERQpmr2b3F5gHMxqdQ/y0zH8CDbXlnDMvFCOBqQ="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kded-6.12.0.tar.xz",
+    "hash": "sha256-YBrJZL2EFFbRyu/pWwSj3wVcqFg9dTNTpVtHpt+2g+g="
   },
   "kdesu": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdesu-6.11.0.tar.xz",
-    "hash": "sha256-qstJ0xPnnxBnlcTat96Zkeb+TnJMK0wZ3u/NFx9qO6c="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdesu-6.12.0.tar.xz",
+    "hash": "sha256-wZ2Nz0x0rXTilAOj79FmIIZF7c7xQpdf+t87Icwi508="
   },
   "kdnssd": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdnssd-6.11.0.tar.xz",
-    "hash": "sha256-ads1S7Km+qwW7B63fm9xMI+OvZIFlnx121usk355m9k="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdnssd-6.12.0.tar.xz",
+    "hash": "sha256-q7RTjqVsff6e2gYzii3TuA9HMmODpsWiPyoJrV+svpg="
   },
   "kdoctools": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kdoctools-6.11.0.tar.xz",
-    "hash": "sha256-383GoCWPXMLlXSSPYWzHxiJOGwYUDetofkAbU3lZ/Ag="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kdoctools-6.12.0.tar.xz",
+    "hash": "sha256-DHLfRaYkeMKvELglXswYunnkEI/0spChNoHjU89cfhc="
   },
   "kfilemetadata": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kfilemetadata-6.11.0.tar.xz",
-    "hash": "sha256-+RkJaer2b50naQzDuFo9GTle42V1gsmubJTEmhEzEsc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kfilemetadata-6.12.0.tar.xz",
+    "hash": "sha256-X7OaNwUVQxfu/3i366d2tRpEY0oSFrYOvn9i7METGPc="
   },
   "kglobalaccel": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kglobalaccel-6.11.0.tar.xz",
-    "hash": "sha256-BVLk5cWKJEczr0nP3QyPwEpjgotsI0azaCAiLV47zvU="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kglobalaccel-6.12.0.tar.xz",
+    "hash": "sha256-HF5+TZtoYus2ofbCP9n/9LS88LT610C65cpY4VyEB/Q="
   },
   "kguiaddons": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kguiaddons-6.11.0.tar.xz",
-    "hash": "sha256-7wkl9gmuW2LtaJRR3+mTdxnOTsJnFJUrVJbj4SjVzFw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kguiaddons-6.12.0.tar.xz",
+    "hash": "sha256-45SCbK3hxdlJEWbzo/TQw9YlvycQY1JnigbS7FNkxTI="
   },
   "kholidays": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kholidays-6.11.0.tar.xz",
-    "hash": "sha256-zNv6ter8BDV0kA1m4AIjJvYEjn3NsJvFON7eqZiJxq8="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kholidays-6.12.0.tar.xz",
+    "hash": "sha256-aYx3RO0ExdOVlgtPTIwHz196KBy5zsaL8w/beEFVA8M="
   },
   "ki18n": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/ki18n-6.11.0.tar.xz",
-    "hash": "sha256-ZYoFzsoYS6Mc5YpunFHudvKClFnFbbzTutOqFX6vEf4="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/ki18n-6.12.0.tar.xz",
+    "hash": "sha256-zRrbzeG637esiUXDwKmvwCsu1kLHaddOG8twoC0HDcU="
   },
   "kiconthemes": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kiconthemes-6.11.0.tar.xz",
-    "hash": "sha256-FnGrP9mx4HU6cGK6uA9UifOsdQ7LMLkduZpmiZiK+4c="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kiconthemes-6.12.0.tar.xz",
+    "hash": "sha256-VLG18oORYtmAhzMocWswzwj5D9B5rYVMwJh4rZs3bs8="
   },
   "kidletime": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kidletime-6.11.0.tar.xz",
-    "hash": "sha256-lu+wtTOjfdsuGIjf99RyLBnEfWYPdNGwpCLrlXGPSII="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kidletime-6.12.0.tar.xz",
+    "hash": "sha256-2KiIqMgDMU66l63yDkj51ZYExIC7A0KLfugycBAPpsM="
   },
   "kimageformats": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kimageformats-6.11.0.tar.xz",
-    "hash": "sha256-DEV4f5fQD8Alf33jJQ2E6VDeKjMsRedSgTj3z4QxVMw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kimageformats-6.12.0.tar.xz",
+    "hash": "sha256-ye/zCJlTC2GT7nhVtFLwc7C2tvkyVRYZXAhDlc3O2jY="
   },
   "kio": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kio-6.11.0.tar.xz",
-    "hash": "sha256-/lEeQ6U4b5Y8mv75OiHA30Siwk/MQXd35NBWkQJHf/g="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kio-6.12.0.tar.xz",
+    "hash": "sha256-FYHk+IV1DwijE0+tR7gelTVW4/yUAok5tH/64KtDLu4="
   },
   "kirigami": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kirigami-6.11.0.tar.xz",
-    "hash": "sha256-IjkslbuDXxFiYlDwcoznNZDbY4gU5xgRSPz2ah9ELqY="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kirigami-6.12.0.tar.xz",
+    "hash": "sha256-0Xfq4YqtNub0HTBxBORaj8xo2xR9uzM/bdsXiihGTnw="
   },
   "kitemmodels": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kitemmodels-6.11.0.tar.xz",
-    "hash": "sha256-OY3E48XERGE1CiCsI0BVuvwrGEKE3eqRVjE072L11qY="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kitemmodels-6.12.0.tar.xz",
+    "hash": "sha256-YmiDEQgrasoiYReBC8OZGwy5UVjexNTIANcKmb3P38g="
   },
   "kitemviews": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kitemviews-6.11.0.tar.xz",
-    "hash": "sha256-42JTaOP4z2EnIYzD6Ef78BdqWXjIYiixGjIK2W/qLLw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kitemviews-6.12.0.tar.xz",
+    "hash": "sha256-+NX/Lk5SNLzo7VaInYs9fpRVTsi0Djl9LprC/8EX49M="
   },
   "kjobwidgets": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kjobwidgets-6.11.0.tar.xz",
-    "hash": "sha256-K7NC5VT47PhNchimVnYo3Mc8G5FNDFqtHIv3dTmG3dc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kjobwidgets-6.12.0.tar.xz",
+    "hash": "sha256-7D4xSYwUCylvXkQuJSCCNDfybLYtcYbxFhN9GbvLnxI="
   },
   "knewstuff": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/knewstuff-6.11.0.tar.xz",
-    "hash": "sha256-izgCtrZDCatnCa81DySNxi4+bVCw207LDJaKz7+yNSA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/knewstuff-6.12.0.tar.xz",
+    "hash": "sha256-8LzKZsJn26M1499esImuQMVmgKfThRdrxE2VHe+j0Ck="
   },
   "knotifications": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/knotifications-6.11.0.tar.xz",
-    "hash": "sha256-ouCBXqblwpT902MWypeSpAb1wSPsAaHHOn5Uywvi6jE="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/knotifications-6.12.0.tar.xz",
+    "hash": "sha256-0oJUc7zE93QjtSZqW5LoGKmpix1nKxwp2PI33RHpkCY="
   },
   "knotifyconfig": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/knotifyconfig-6.11.0.tar.xz",
-    "hash": "sha256-YSURFhdYFEqdPZnU8KnrdZMcP4r1lm4EWgiAI8odDG8="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/knotifyconfig-6.12.0.tar.xz",
+    "hash": "sha256-U0SPmB0WVuQjNSoBcj3iq5k+W7o5pz9t5CLrTestqqs="
   },
   "kpackage": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kpackage-6.11.0.tar.xz",
-    "hash": "sha256-v8cE6hcI83FQqdFO3Lue7Y6/jVR1OTDaY0Ms2pVKHqc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kpackage-6.12.0.tar.xz",
+    "hash": "sha256-qNZQX6alO/3MMfqPKtCpIm7J+vq8DAEgSQ++trAX+0o="
   },
   "kparts": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kparts-6.11.0.tar.xz",
-    "hash": "sha256-OZXzVWq6Q03nsT2uCZtRoKhq6t5guh4GWSg21AZpu2o="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kparts-6.12.0.tar.xz",
+    "hash": "sha256-uJeqMkED75dM5ROVVHP+Zf6uq6Td+Z+0zIZ3IRT6kww="
   },
   "kpeople": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kpeople-6.11.0.tar.xz",
-    "hash": "sha256-P2evQ0QjWOe02aCoHYYTNwf/quD14FxIqh85DsR/+Ws="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kpeople-6.12.0.tar.xz",
+    "hash": "sha256-pD3d54MlDX+1nT3814DPJ6t+QCj2snwDVR/Rei0xV+Y="
   },
   "kplotting": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kplotting-6.11.0.tar.xz",
-    "hash": "sha256-zrkVzAJs0g/xDo/bPkkU6mH3Noai2f5qiDml6tFKmJI="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kplotting-6.12.0.tar.xz",
+    "hash": "sha256-RidBrgpxcNRT1KqT2BP/nQ7XDL42OIhVY3rpWxsRy/4="
   },
   "kpty": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kpty-6.11.0.tar.xz",
-    "hash": "sha256-8dmFvwoUBhp2THwBvLbPKEpZrYLeE+cs/RvSaIGe68I="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kpty-6.12.0.tar.xz",
+    "hash": "sha256-hOcTzPYwyRo1HMrj2Vw7hXtn5Eb8SRpioBPcEBlPgDo="
   },
   "kquickcharts": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kquickcharts-6.11.0.tar.xz",
-    "hash": "sha256-/8Naew3eUqza5QiSWlVbdgBsydS3jrAD6aMc1DnymT8="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kquickcharts-6.12.0.tar.xz",
+    "hash": "sha256-4zE7TcXiYBQloQPW9wzmHeoDQP6qBdH9mb9EU70d43o="
   },
   "krunner": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/krunner-6.11.0.tar.xz",
-    "hash": "sha256-IXnaZWN12IOep8LFAgh7UnxnFeEBhYKsj2NhLKUnqpA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/krunner-6.12.0.tar.xz",
+    "hash": "sha256-zgzjKC/J0fgRp7TEz7AV57n82NbKytlF6KOHV3E71Rs="
   },
   "kservice": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kservice-6.11.0.tar.xz",
-    "hash": "sha256-FhzSlld/+YArCIsGhm7Fq0wcGm/hn3a7UTTN+KarQAU="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kservice-6.12.0.tar.xz",
+    "hash": "sha256-lTO5OpUE3fLx6OaWvPraDDeRAZ7o6M++4E2dHRS2uWQ="
   },
   "kstatusnotifieritem": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kstatusnotifieritem-6.11.0.tar.xz",
-    "hash": "sha256-JsksJbH3Apa96ecfuh9xl3jIXLVyJ/YEX2Bq+ZxIqL0="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kstatusnotifieritem-6.12.0.tar.xz",
+    "hash": "sha256-Ww57IEktvZ1XQruv1vhXfcaCSAphXhll88U3QeaE/D0="
   },
   "ksvg": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/ksvg-6.11.0.tar.xz",
-    "hash": "sha256-BTCS42t23u/+GWKa4So3KxcvlHvuPMIDTGjnuk4dps8="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/ksvg-6.12.0.tar.xz",
+    "hash": "sha256-dAfNrJ8f43cK2oig4UuKx9+sbfE3FFAeHXGz0PBFanc="
   },
   "ktexteditor": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/ktexteditor-6.11.0.tar.xz",
-    "hash": "sha256-gtM9zK2Y4vUU3k0XxOZlGX/dhYilWXk1j4iu6sb8RBk="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/ktexteditor-6.12.0.tar.xz",
+    "hash": "sha256-1dIepl+chKm9o/utPY33DHaSTZ1WGCIGnuuc6GKSSj8="
   },
   "ktexttemplate": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/ktexttemplate-6.11.0.tar.xz",
-    "hash": "sha256-sPMMbkmhMs31hyKOC6Hh2XTMFV0jO1f/YX9dVef3uQU="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/ktexttemplate-6.12.0.tar.xz",
+    "hash": "sha256-n//X9skwmy/KOXz+29tV3tM+So5UOODc6/M7b5UAaZw="
   },
   "ktextwidgets": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/ktextwidgets-6.11.0.tar.xz",
-    "hash": "sha256-DwQ7imBpjM24jj1pV7X1yXz+eT6i7qQh/EZ//98gBpc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/ktextwidgets-6.12.0.tar.xz",
+    "hash": "sha256-aY4r5/xv0ntKpMGSoasLCrwIEhY5d1xP9PS0yB2PBB0="
   },
   "kunitconversion": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kunitconversion-6.11.0.tar.xz",
-    "hash": "sha256-jSaoPRNxvXDEgoFwhoDGnmH6ykSWPeq1LQfJcjwn7kk="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kunitconversion-6.12.0.tar.xz",
+    "hash": "sha256-4pikWf+YHcgFKSBmBPpZkcJrzxnSiRdxaMOdubvA4II="
   },
   "kuserfeedback": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kuserfeedback-6.11.0.tar.xz",
-    "hash": "sha256-rFFre4+c0IkWZPi1gNClpcSUz2tdv93Ye29iVlSLeRA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kuserfeedback-6.12.0.tar.xz",
+    "hash": "sha256-b0VTezJ02Zw9Ubtc407++bVqZqhgkApjigbmZIsTMCw="
   },
   "kwallet": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kwallet-6.11.0.tar.xz",
-    "hash": "sha256-zpSwMkRu0eE4PmcxhbWkNy3uq3Hfi3pJCDobbq2CLgk="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kwallet-6.12.0.tar.xz",
+    "hash": "sha256-0j5/29pmZJBGK7v9UIeSTtRRtw3P9vpMmtNU257VrQA="
   },
   "kwidgetsaddons": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kwidgetsaddons-6.11.0.tar.xz",
-    "hash": "sha256-HGTnNUgEhF2wzYOuZx37XSywgwhVGgtse4ozmqbctDY="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kwidgetsaddons-6.12.0.tar.xz",
+    "hash": "sha256-As5grIui5xcYBxX3+3CwJNMMQ2+C+rbOGlRGlqnwwc0="
   },
   "kwindowsystem": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kwindowsystem-6.11.0.tar.xz",
-    "hash": "sha256-2HLoXQkV3Vzx4rr4n772LphV/zMX7MWTmIK8FyRijVo="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kwindowsystem-6.12.0.tar.xz",
+    "hash": "sha256-bn8Oob1bGw+B94X/D93rlDIiOC8cEbUgH2m2xidjtvY="
   },
   "kxmlgui": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/kxmlgui-6.11.0.tar.xz",
-    "hash": "sha256-acOmpjY72+PMus524jxszsFz6w+cGVTvcxfZmNbttvw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/kxmlgui-6.12.0.tar.xz",
+    "hash": "sha256-PDCkTj1Rdt42r1a2wp2GQT/VjGOGZ5xiIqpNC0bQ2Iw="
   },
   "modemmanager-qt": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/modemmanager-qt-6.11.0.tar.xz",
-    "hash": "sha256-pjYyOQLFepq/GZFo6cM7NDLFOOJ2JR5rt851P//vX+4="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/modemmanager-qt-6.12.0.tar.xz",
+    "hash": "sha256-HuUSPviznfy9zwTTEvAjS4Z2vNwO+sI8RiPAqJYvTto="
   },
   "networkmanager-qt": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/networkmanager-qt-6.11.0.tar.xz",
-    "hash": "sha256-5uFyMk5Ml4WRKZ4pga1q445dHj1422rIN1FgSvICtgw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/networkmanager-qt-6.12.0.tar.xz",
+    "hash": "sha256-s7Asg2PqptULmHgOiSLDWgck0lT1sVYYe9oyD/gHqc0="
   },
   "prison": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/prison-6.11.0.tar.xz",
-    "hash": "sha256-fMjf8+8XKyTRDuUMCHbXnIdzC2+yO9Z4cI93cLnaTyA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/prison-6.12.0.tar.xz",
+    "hash": "sha256-AABM15tQ2zxDl/apKKvrnB3MNI3NQ3sVjFfa2uhshoE="
   },
   "purpose": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/purpose-6.11.0.tar.xz",
-    "hash": "sha256-SOFy8Fhp4aLMGeDrYjCuEs/iPSNLQNbTuy9BHH9phOA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/purpose-6.12.0.tar.xz",
+    "hash": "sha256-r46HaFgvNXwI86F3Z0f0xKLFqMx9pVoK9WfOX1OtBg0="
   },
   "qqc2-desktop-style": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/qqc2-desktop-style-6.11.0.tar.xz",
-    "hash": "sha256-mWVCcWGWv6yKIoo2tGGMmS4ZN4J3nc9BONY444MGZSw="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/qqc2-desktop-style-6.12.0.tar.xz",
+    "hash": "sha256-j7jay+aPaPly3bHM7vFbnXDX5R7yBKbyX4MpgQyoliQ="
   },
   "solid": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/solid-6.11.0.tar.xz",
-    "hash": "sha256-zezHZluAGlCLmtCSmwJayT/ih75QNYnI2MOKUgwlCNc="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/solid-6.12.0.tar.xz",
+    "hash": "sha256-S9lrOUcjvlM6MEBIBL5Avkld+uBaRDDAESI9YD19hmY="
   },
   "sonnet": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/sonnet-6.11.0.tar.xz",
-    "hash": "sha256-GUQd5i2dl/YeSNJuADVD51YHsrqPbk/rGflWKJryHWA="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/sonnet-6.12.0.tar.xz",
+    "hash": "sha256-vuzKUsuVoEp6BDeAKWWVBesXoL1N/wkV1+XhyKO3XNI="
   },
   "syndication": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/syndication-6.11.0.tar.xz",
-    "hash": "sha256-2InFU6UYkzkhfo0GtihZWro8hCt0aT56gXlgaxNinh0="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/syndication-6.12.0.tar.xz",
+    "hash": "sha256-vH0CgitnBfkxLsoR8vHE3aTuE3+JgYV1TpoXHkKORyA="
   },
   "syntax-highlighting": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/syntax-highlighting-6.11.0.tar.xz",
-    "hash": "sha256-sj274ZUDCiknyq/F/fTKejcsRMqVAT1hFQN/5i4fy1E="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/syntax-highlighting-6.12.0.tar.xz",
+    "hash": "sha256-VkSvkAvqQNTaWo+eH7VzACMGrp4oSkOuU0LRphgQ5Is="
   },
   "threadweaver": {
-    "version": "6.11.0",
-    "url": "mirror://kde/stable/frameworks/6.11/threadweaver-6.11.0.tar.xz",
-    "hash": "sha256-xAjZ7zwT6ZBubvGhYt71v3RZ8JkZexeI6z2W30UF3Y8="
+    "version": "6.12.0",
+    "url": "mirror://kde/stable/frameworks/6.12/threadweaver-6.12.0.tar.xz",
+    "hash": "sha256-7Hf7r7vZpr7wSOV+C9ZJmbHBezG0PVmjxamBqxjy4b4="
   }
 }
\ No newline at end of file
