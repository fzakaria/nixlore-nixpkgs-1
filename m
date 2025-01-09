From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages: Frameworks 6.9 -> 6.10
Date: Thu, 09 Jan 2025 15:01:20 +0000
Message-ID: <372400.patch.6c35e1fcea7d@nixpkgs.nixlore.dev>
In-Reply-To: <372400@nixpkgs.nixlore.dev>
References: <372400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372400/commits/6c35e1fcea7d8d87cd1e9b95503c2aab6ac9a5c6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 1 file changed, 216 insertions(+), 216 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 232d8569e4ce..40280e6404f7 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/attica-6.9.0.tar.xz",
-    "hash": "sha256-hjWSyjfU+XvffjTfuPnxIIly+effo/omDqRy4SzRfBY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/attica-6.10.0.tar.xz",
+    "hash": "sha256-82wurLytjAgDbp91JRRL7J98XYbxFQ1J+duePcFKv0U="
   },
   "baloo": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/baloo-6.9.0.tar.xz",
-    "hash": "sha256-0fTnWdFAdONlllIiB2yHU58h4k2Oh2i+fJ+WA4hTYNA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/baloo-6.10.0.tar.xz",
+    "hash": "sha256-VIAZdA2UYtEK2GL8+AG+8WY2UxXa9zIJrYbLduASryo="
   },
   "bluez-qt": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/bluez-qt-6.9.0.tar.xz",
-    "hash": "sha256-EG3relMbKrgQb0/B6mYdhFfLj/eTxDai67nxgnwCF8g="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/bluez-qt-6.10.0.tar.xz",
+    "hash": "sha256-YqR7dwViXW66gtJk9fpCgg//r8je9lyc0AZAtHN8gi0="
   },
   "breeze-icons": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/breeze-icons-6.9.0.tar.xz",
-    "hash": "sha256-YY9jO6+wpaq6qT6qZzPf69bnkwPvHQqT3PJJGBiWvtk="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/breeze-icons-6.10.0.tar.xz",
+    "hash": "sha256-/kWOuVe+ZV6oAdQfHdPEz6gp57pgQLONadCfa2nDHio="
   },
   "extra-cmake-modules": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/extra-cmake-modules-6.9.0.tar.xz",
-    "hash": "sha256-zsBrJeFm7bcaGpc2QcT1/DyHEt3j+z5jnbWGUVzBZC4="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/extra-cmake-modules-6.10.0.tar.xz",
+    "hash": "sha256-UGmJoNQAkTQD5mnBkSI42wU81rON/3Sxfi5vh5x5zKA="
   },
   "frameworkintegration": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/frameworkintegration-6.9.0.tar.xz",
-    "hash": "sha256-ua+z2U3KGp5ATLGcmbrK5+TaaH4PFUueOWny+cOOnbg="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/frameworkintegration-6.10.0.tar.xz",
+    "hash": "sha256-Yfw1z/sIY1F/ogcrlkdr8QlJnVj7MmQGK0C+Uo3Tr4I="
   },
   "kapidox": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kapidox-6.9.0.tar.xz",
-    "hash": "sha256-eCHAYSZflabbcOrpjunlYCxeYBvWbD189s0PRYqQgzE="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kapidox-6.10.0.tar.xz",
+    "hash": "sha256-4occRoet+KNo2yMd51JdN1EOonVGO9JxKJhsaZEpdMQ="
   },
   "karchive": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/karchive-6.9.0.tar.xz",
-    "hash": "sha256-JGrY3StfuD3xywX/H9OTT4pSvpTRJDUPnmt8NCDpxHQ="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/karchive-6.10.0.tar.xz",
+    "hash": "sha256-rFFgwZ3RELva3rqcU1XL/TtcG9AM49vcSghXdmmMikg="
   },
   "kauth": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kauth-6.9.0.tar.xz",
-    "hash": "sha256-hM8VcpvSSKqdeMG/7PaBYXgtUhrBSptqW9rMKcvj3sY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kauth-6.10.0.tar.xz",
+    "hash": "sha256-viVgG5GxKaSOSXIxviUToeuMlweoLTg5VWFlbR3xCYg="
   },
   "kbookmarks": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kbookmarks-6.9.0.tar.xz",
-    "hash": "sha256-kyI0vtv1pYh/I8YQAQyMcLNrXc5PTExddvR6ks6OV3o="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kbookmarks-6.10.0.tar.xz",
+    "hash": "sha256-iR6xLSuaLDzfv9uiUFmcVE1xhs6NHvB/T8TM4dV6lFs="
   },
   "kcalendarcore": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcalendarcore-6.9.0.tar.xz",
-    "hash": "sha256-hhcn+VNo6XOcETX4nRegtJnaa3Dhbx7146VlIuWmQQw="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcalendarcore-6.10.0.tar.xz",
+    "hash": "sha256-mI8v1kg0GWc4TZXT0Su5Nqinc3qTHnLCtWFgULwwM2o="
   },
   "kcmutils": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcmutils-6.9.0.tar.xz",
-    "hash": "sha256-eb8qGKtOqOF1KxT1lkzkSQe1HhxfyNy2IMZv1f2zaic="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcmutils-6.10.0.tar.xz",
+    "hash": "sha256-pLy0sE7koDqan9u5bCc2Ah2Usiwi+NXV0Ve5zpgusAE="
   },
   "kcodecs": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcodecs-6.9.0.tar.xz",
-    "hash": "sha256-yIpN70Vkp0a7imp8EnCUrpt+R+GlrST4f/tmQ9QrDLE="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcodecs-6.10.0.tar.xz",
+    "hash": "sha256-lhg/+7GFAs1ntvx4rChuIz70buDXE+4d8stME48hQaA="
   },
   "kcolorscheme": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcolorscheme-6.9.0.tar.xz",
-    "hash": "sha256-cb6q4IspS16/JcUXSh1Vys3OXomR6RZ9FDpEi5V0KBo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcolorscheme-6.10.0.tar.xz",
+    "hash": "sha256-8HDtWT8dQBCvWlbiR1Mr6WosfKm+/JIrCEwWIVr3m98="
   },
   "kcompletion": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcompletion-6.9.0.tar.xz",
-    "hash": "sha256-3M5BU/oTose4b1+yZBN3/tpYfkr0eKOTf7m8cnXbiRw="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcompletion-6.10.0.tar.xz",
+    "hash": "sha256-tW6SW76IHIn86cgEQeFWWtGt/LFvHKxbsIooH7kzS8k="
   },
   "kconfig": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kconfig-6.9.0.tar.xz",
-    "hash": "sha256-uLnfsLxbwPnEUWTgLJiN2KsQo0rqDICxlF/QsyZ6xvk="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kconfig-6.10.0.tar.xz",
+    "hash": "sha256-AO8sdb5ous+MMOO/ByNYuPbSvHjUYuexTAhoCMadjX8="
   },
   "kconfigwidgets": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kconfigwidgets-6.9.0.tar.xz",
-    "hash": "sha256-yVaMvdkWmklqJikzg8xPfHnpSHH3apFG+xZ8PHWbBMo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kconfigwidgets-6.10.0.tar.xz",
+    "hash": "sha256-XLF7yvquPu/BRPsQFPFMuZmMnhO3FICNlAqyDZwPtRw="
   },
   "kcontacts": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcontacts-6.9.0.tar.xz",
-    "hash": "sha256-xklGI72GbW9vmkL9DH/yvE2Yyo2Ut+aPhSmvCfMh/Jw="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcontacts-6.10.0.tar.xz",
+    "hash": "sha256-tiKtARklWE+4LPC/6nE/3dQQHEerbCPvtfuHjxpptG0="
   },
   "kcoreaddons": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcoreaddons-6.9.0.tar.xz",
-    "hash": "sha256-nOee7v9iwN9Gvh2xdjA0Tpvuf2NlVEHmJpI9PU+Yb70="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcoreaddons-6.10.0.tar.xz",
+    "hash": "sha256-ib8odHkV6YfKshx3OXsJccr/oSWLb1dVQ9c9QYgYSnI="
   },
   "kcrash": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kcrash-6.9.0.tar.xz",
-    "hash": "sha256-qXNOSK1CW7QmKU8t5rre87SF/1ubsnO6Uf4srHqnpFY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kcrash-6.10.0.tar.xz",
+    "hash": "sha256-wDKdpqwoqqyCTbI15XiZnkpIflztuzzsOmo56e6bXbQ="
   },
   "kdav": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdav-6.9.0.tar.xz",
-    "hash": "sha256-WsWBjom8noEZ8QpGvDyOVIeNtOmhLDoHSB3ryNU2y9M="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdav-6.10.0.tar.xz",
+    "hash": "sha256-Lo7/Pow1ABaIgHqX5JCm54Uaehof33LfVVmGO4YSkD0="
   },
   "kdbusaddons": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdbusaddons-6.9.0.tar.xz",
-    "hash": "sha256-MKCxj3AoMO4+mulPDZU7C/g189nINssiNm3kgGWjp0w="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdbusaddons-6.10.0.tar.xz",
+    "hash": "sha256-6Iv6pqEPgNn3shFigcRIUhOYTK7VVaxoVXu1PuiLuzI="
   },
   "kdeclarative": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdeclarative-6.9.0.tar.xz",
-    "hash": "sha256-GiZt0qKRL/5jLkVdgjp2ydv7RJd8B4OLxE5FflvsmOs="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdeclarative-6.10.0.tar.xz",
+    "hash": "sha256-256yteYVtISUnkGsWgXFzqE24jHRWj3iA5As7c39nnM="
   },
   "kded": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kded-6.9.0.tar.xz",
-    "hash": "sha256-OddDQ9uQG4QZJEc470xtnosaMzEnjVX1eBGwFq2wKp8="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kded-6.10.0.tar.xz",
+    "hash": "sha256-VgHZ2/3JUH/q8X9HdLt9EtOMfhlySui5h2OaFv8Oao4="
   },
   "kdesu": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdesu-6.9.0.tar.xz",
-    "hash": "sha256-GoSkYTce0JhOerIlyXToDl8a+3DfzldYKptnzbQO0bo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdesu-6.10.0.tar.xz",
+    "hash": "sha256-WrmTq8qFy1eYu0N7lqKz2IB534YSjuMNZu4R9g5Rwi4="
   },
   "kdnssd": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdnssd-6.9.0.tar.xz",
-    "hash": "sha256-UnxWWfRAl/vrU8K/M20qA1+/KFNfdJFmLGdYJZ4edlo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdnssd-6.10.0.tar.xz",
+    "hash": "sha256-/Y8IUB/EC5op/DcPf3hxCD8kiZIuG9ULxbD9eAF9qic="
   },
   "kdoctools": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kdoctools-6.9.0.tar.xz",
-    "hash": "sha256-bMQ/fbbfcDzeHG+7JN68+xHD348Xa+EBV34hWC0CCco="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kdoctools-6.10.0.tar.xz",
+    "hash": "sha256-A/qY4SEyNe5NSDnRbj7bIu5WhJuasD0UBjnPn6y2sDg="
   },
   "kfilemetadata": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kfilemetadata-6.9.0.tar.xz",
-    "hash": "sha256-0XtpLqesDZuuyx3OOqEKVi2zqa5+ktwrncYETfoR3As="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kfilemetadata-6.10.0.tar.xz",
+    "hash": "sha256-EAtIdwoWuOEt0+xAdb3TuDM+eWLS/HSSzQd9zAPjw1U="
   },
   "kglobalaccel": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kglobalaccel-6.9.0.tar.xz",
-    "hash": "sha256-BhpQb1zO/mLF2Spu0Qm08B4UpMi9XUK2IsjIRH914f0="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kglobalaccel-6.10.0.tar.xz",
+    "hash": "sha256-BbDsakTUPOepz9bNcMjQfcpcX2IWlor4Eo/ppe2bGSg="
   },
   "kguiaddons": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kguiaddons-6.9.0.tar.xz",
-    "hash": "sha256-98MgvqX7D8wkfgThCS4ZIGoSmIUxEqh8ZQctM63IRoo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kguiaddons-6.10.0.tar.xz",
+    "hash": "sha256-s74EB3MT5VnFqPZkkdXShs7+lHqvfIk3VEzoWvSFP/o="
   },
   "kholidays": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kholidays-6.9.0.tar.xz",
-    "hash": "sha256-tAnsy6v9ayl3GVPGoDduT34WwNUzbV/oO29reh94bgA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kholidays-6.10.0.tar.xz",
+    "hash": "sha256-eI7+ynpVJMWmaGI6uoMK1th1qicR8MrF8jKa3Sq0RY0="
   },
   "ki18n": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/ki18n-6.9.0.tar.xz",
-    "hash": "sha256-c2rhDjqMXc7RVdM0f529kcNPSF10lYFfhfTWJGgaGGA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/ki18n-6.10.0.tar.xz",
+    "hash": "sha256-L1nwk/jONAq0bFVrNcLq0rlt/rL/ACTFU6yMU+m4oRo="
   },
   "kiconthemes": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kiconthemes-6.9.0.tar.xz",
-    "hash": "sha256-4k1LT4vQnW7dYeffsgMwFzUkUuroecEmAgCoHUi8mW4="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kiconthemes-6.10.0.tar.xz",
+    "hash": "sha256-FYB+eFGDwEiBCvAUGzpWAIXyu/APOiH+li6zemc/kxQ="
   },
   "kidletime": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kidletime-6.9.0.tar.xz",
-    "hash": "sha256-4WZe8xRmDYST8zAGnEd9HIz7CXe+S584DY5yayaU0kI="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kidletime-6.10.0.tar.xz",
+    "hash": "sha256-+iX+hmrv1FNgIhQoIs6YVveoX/qVBwmAUn3psx6rCYg="
   },
   "kimageformats": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kimageformats-6.9.0.tar.xz",
-    "hash": "sha256-gxfc5mp3NkjFwA8KZ2FWxO5OcdfJhUCQDDG3twpQ9t8="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kimageformats-6.10.0.tar.xz",
+    "hash": "sha256-4W8y7mQ5MZmig5Qvb+e293s3RgNPkOQkRonCj6qx+dM="
   },
   "kio": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kio-6.9.0.tar.xz",
-    "hash": "sha256-U2CWKwubwG0B+GiIyJbKWRzNLQvKebf1zENnpuMbNos="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kio-6.10.0.tar.xz",
+    "hash": "sha256-frRUQ48Unn7VE8O71Sa2fj4+z+Mq58mGFouqWWALaZw="
   },
   "kirigami": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kirigami-6.9.0.tar.xz",
-    "hash": "sha256-o0Kci89A4lLRGwpMNaQ8BDOpg16hszNYBwc3m3tcgsA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kirigami-6.10.0.tar.xz",
+    "hash": "sha256-LiRf/Xnsofz7WR9D/znnwvUWDoaKNuIOu+LWbFUNqNQ="
   },
   "kitemmodels": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kitemmodels-6.9.0.tar.xz",
-    "hash": "sha256-q02vwMqCGfpHiUOfWsoIpyusYNoLKQJnEGNq9+iLcyQ="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kitemmodels-6.10.0.tar.xz",
+    "hash": "sha256-g4WaSu5nv152ipMyVCImTLnoRwE/KBxcsC5jHDs7AAc="
   },
   "kitemviews": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kitemviews-6.9.0.tar.xz",
-    "hash": "sha256-h0sH1CmdgSqI8ei1+ONWzpjCuCPlJ686cpCcosUOPPM="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kitemviews-6.10.0.tar.xz",
+    "hash": "sha256-ixX/VxnqZenQxyLupkEuMS0F2dpJyHLK+dl9Mp1W120="
   },
   "kjobwidgets": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kjobwidgets-6.9.0.tar.xz",
-    "hash": "sha256-gYZ5eKOt1cJTnmrEz9FxGuRM61D0ZU9ZjF3QqwVVNxY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kjobwidgets-6.10.0.tar.xz",
+    "hash": "sha256-7j/10hyEhJWdCvGXanwbqwH0NoQU3y67LLhUCzwoaRs="
   },
   "knewstuff": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/knewstuff-6.9.0.tar.xz",
-    "hash": "sha256-rjc4UV0X7LVqK02xeioxfxs2dlGPw11GFjG8tvpGxOo="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/knewstuff-6.10.0.tar.xz",
+    "hash": "sha256-gctepU/gPSf4Ckgd3hinZ8oalSZ0A72HSDz92BmB5Oc="
   },
   "knotifications": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/knotifications-6.9.0.tar.xz",
-    "hash": "sha256-Mz/hvRekqRjOptUf0FNci4jh+y5PgspzDQ+LSPDwQi8="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/knotifications-6.10.0.tar.xz",
+    "hash": "sha256-NreIHVBADze0866qTApqlD5Xg9NUQeKwys3G2tBq8qE="
   },
   "knotifyconfig": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/knotifyconfig-6.9.0.tar.xz",
-    "hash": "sha256-GbAwR35gn/V20tgIhnM68gm10NI4TdHRGHfLncOApIk="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/knotifyconfig-6.10.0.tar.xz",
+    "hash": "sha256-8LpEeljt79gwKQXtiAMCkZkOJz7e2X0R0rfemGo10Fw="
   },
   "kpackage": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kpackage-6.9.0.tar.xz",
-    "hash": "sha256-YqdriWN4tLejklKPv7n/hCf5n3J/8n4qXgb+XL71Z6k="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kpackage-6.10.0.tar.xz",
+    "hash": "sha256-D0nBzbSeAcbc43KrvJgUzL10t/KxMMcxBnQ0XjSYzsE="
   },
   "kparts": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kparts-6.9.0.tar.xz",
-    "hash": "sha256-r8nE6JezcaUViTQu0Fc4ib9Pq3m4G5ppUKRc2frt14g="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kparts-6.10.0.tar.xz",
+    "hash": "sha256-o8Rg9jXzLiVAk9o9RtU/6aSnzKWYcUkEeYG0d8UKBgw="
   },
   "kpeople": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kpeople-6.9.0.tar.xz",
-    "hash": "sha256-J+5bX4ZdMJN0pT1Aht7hTPTgL5ndmub65xp+PgKtdCI="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kpeople-6.10.0.tar.xz",
+    "hash": "sha256-qZHFOdeWTf2UeIn9P5suElnYwNPcaTwUwb382NKZcfA="
   },
   "kplotting": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kplotting-6.9.0.tar.xz",
-    "hash": "sha256-XhiD0QfeFszXonMjxVdbsewv7CLETJwxmbPeiF9cGPQ="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kplotting-6.10.0.tar.xz",
+    "hash": "sha256-aUHZMBm/semXfPpZK6EQ+/nDt/JHr0DzNuBABx+SLT8="
   },
   "kpty": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kpty-6.9.0.tar.xz",
-    "hash": "sha256-U1GwFYWt/plUJW2Td/5dluDJQ6qu63g1eiOPmEMEoj0="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kpty-6.10.0.tar.xz",
+    "hash": "sha256-H8zZLWfqwL/q2sO627QJ3Ncg7SJChO0FYWarV4fy1kc="
   },
   "kquickcharts": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kquickcharts-6.9.0.tar.xz",
-    "hash": "sha256-3xfDNq64heDVM5Fr9SEZEOTwhE+LzItFQj3ZoKAoOe8="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kquickcharts-6.10.0.tar.xz",
+    "hash": "sha256-ogNvex7nq7nCeMeCL8GHI9Zh2Fbanb+fAGzuvtcxWY8="
   },
   "krunner": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/krunner-6.9.0.tar.xz",
-    "hash": "sha256-60pe5zC41TZB2LCL3rjUuwZbGbbeP6KuklBDaCLwDYw="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/krunner-6.10.0.tar.xz",
+    "hash": "sha256-RZyXrVEMNWXUVHtRxNuvGbODTAr993v27k3/NGlX1is="
   },
   "kservice": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kservice-6.9.0.tar.xz",
-    "hash": "sha256-9P9XT0IrJ1dfBMdJFpQWLGHH20rZI1ZUCPojuafpZ18="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kservice-6.10.0.tar.xz",
+    "hash": "sha256-BK1ThQln44gi+K8WUrEYmSzRv6OC4nGCeLtt4DoL27M="
   },
   "kstatusnotifieritem": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kstatusnotifieritem-6.9.0.tar.xz",
-    "hash": "sha256-cwiiYVpgakTT6mU5JeNM+AOp9PTOo2NCclAk/O5jwIM="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kstatusnotifieritem-6.10.0.tar.xz",
+    "hash": "sha256-T6GYQ6c3tDZ00Zua0xRmxqpku+J3CQc8PiwzqgO/rCI="
   },
   "ksvg": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/ksvg-6.9.0.tar.xz",
-    "hash": "sha256-zNc24DKkCJ4dGy+Cm1VAf/0zOhg/jMoa1BGE5ouevNY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/ksvg-6.10.0.tar.xz",
+    "hash": "sha256-Fz4VH274NgFJ+DWx/HSU6Xoz+QVtKUqyE8nvnm2E0Mg="
   },
   "ktexteditor": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/ktexteditor-6.9.0.tar.xz",
-    "hash": "sha256-GxZg3GoH8h2Z/lSVlR8l8en2HbY/j1C8L2EEgrwVs8o="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/ktexteditor-6.10.0.tar.xz",
+    "hash": "sha256-P4DE/rhzfO+Dd14sefhgYMFq+J7otI4tcvlL3BoYC58="
   },
   "ktexttemplate": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/ktexttemplate-6.9.0.tar.xz",
-    "hash": "sha256-TF9sce4YlShal+EymmDGoNxfispIdZcPS990QvIRyKk="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/ktexttemplate-6.10.0.tar.xz",
+    "hash": "sha256-PjkZCtuQ1PcWcuM9EXs1/oSo81qqkKZ4hGQBBEiUqj0="
   },
   "ktextwidgets": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/ktextwidgets-6.9.0.tar.xz",
-    "hash": "sha256-2pZsbgHPsxJewxpNIUk3KhnRSBRBhp7On87ztwuzUU0="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/ktextwidgets-6.10.0.tar.xz",
+    "hash": "sha256-TbZ75w2mjj/SwqnTNZ3PubEeuCo08riNPm7QjjWKsHM="
   },
   "kunitconversion": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kunitconversion-6.9.0.tar.xz",
-    "hash": "sha256-6lesb6DMwi28vPhwV8q8gTp/eyWlz6Q0mCnQDhNL/Rw="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kunitconversion-6.10.0.tar.xz",
+    "hash": "sha256-I8WZBNSASd648d6KpW57DBCp/IKAjzajL09EZDOGnb8="
   },
   "kuserfeedback": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kuserfeedback-6.9.0.tar.xz",
-    "hash": "sha256-0SvsDAOW9YlCOneoqOPI5/3I6cuI7G6zWtl4oxJ65eg="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kuserfeedback-6.10.0.tar.xz",
+    "hash": "sha256-XdF9pxaampDIJ1dTbGZ9dI0ZCZhbl5ux4uUdqEoHNy8="
   },
   "kwallet": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kwallet-6.9.0.tar.xz",
-    "hash": "sha256-UjEeZWRFv24Wyu1RRomLLSMwncw1v9HOTJHAu9BAU3w="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kwallet-6.10.0.tar.xz",
+    "hash": "sha256-4Zk5EaFbQxjWSrzgrNwbX8WmEW3HWV7/ht3gOzXmvVA="
   },
   "kwidgetsaddons": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kwidgetsaddons-6.9.0.tar.xz",
-    "hash": "sha256-vafVzvMQrTuOCqmszzGcM0nit8vq1nO9JaOa9ZN4ekg="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kwidgetsaddons-6.10.0.tar.xz",
+    "hash": "sha256-4PpJQ9eHQof9LCwlTx7yHt9+VztrGTVN9f3vjLvv504="
   },
   "kwindowsystem": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kwindowsystem-6.9.0.tar.xz",
-    "hash": "sha256-mw+W+wBz97qJeIzVoQ+6b5YM6obrorAzNvpuMJ5eh1s="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kwindowsystem-6.10.0.tar.xz",
+    "hash": "sha256-BGt6oiR4ETI+SLYpiEuCSm/+xHXfIxYlbn/wud9neUQ="
   },
   "kxmlgui": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/kxmlgui-6.9.0.tar.xz",
-    "hash": "sha256-OSAlkseP5yKQPClciRoLWN0EEZM0YUEgAPVifLv6fYg="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/kxmlgui-6.10.0.tar.xz",
+    "hash": "sha256-Vh+nVWONoWyuIEtnD2L6twFWuRIbkxNhIjjKnJ6OEpI="
   },
   "modemmanager-qt": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/modemmanager-qt-6.9.0.tar.xz",
-    "hash": "sha256-39BgDZyT/tIp7Z4ATMoAGAz/8O0Qwb/U6yTYicLx0FY="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/modemmanager-qt-6.10.0.tar.xz",
+    "hash": "sha256-ZAo/lkh/Podeg++BXxThB3BCrp7oMnaz1/f8OHXi7hU="
   },
   "networkmanager-qt": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/networkmanager-qt-6.9.0.tar.xz",
-    "hash": "sha256-l9i1P2+HDnfpWvl2ka8eRjZzunsFRh6RwmqYAfOktFs="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/networkmanager-qt-6.10.0.tar.xz",
+    "hash": "sha256-L0N6trU0+33N5u1A69wsFoBTL3QrjjJupopHrlgXMZE="
   },
   "prison": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/prison-6.9.0.tar.xz",
-    "hash": "sha256-6EE1RzdWp7bN/LwCa0ZBEtwCwVhVDsMUmzCOBlp5hEM="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/prison-6.10.0.tar.xz",
+    "hash": "sha256-tKDzleylDIGPjgZWsEZkeDRTsamnCaSkWori4nNgLHs="
   },
   "purpose": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/purpose-6.9.0.tar.xz",
-    "hash": "sha256-FwmjHURue+QyF5t/zS7ibo47n94KOas1V4NWQ4c65Vg="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/purpose-6.10.0.tar.xz",
+    "hash": "sha256-Gd55Q993LBtc4ncQmaF1Nul+f/bFpUEcE0bCWyTlGlc="
   },
   "qqc2-desktop-style": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/qqc2-desktop-style-6.9.0.tar.xz",
-    "hash": "sha256-PpwGmOezkrERDAFtYyvOIbMvgeZa39ooW20B1tbrRGk="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/qqc2-desktop-style-6.10.0.tar.xz",
+    "hash": "sha256-nhlUD4+n0Oah/7HDU6JOjH+OKzeoWUOTr3pNXZ4OjlE="
   },
   "solid": {
-    "version": "6.9.1",
-    "url": "mirror://kde/stable/frameworks/6.9/solid-6.9.1.tar.xz",
-    "hash": "sha256-JU1WLaZhGhXx9hfnr7eNRwJFW4nKld4dup9rmSgyA2c="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/solid-6.10.0.tar.xz",
+    "hash": "sha256-JIkugaMEf3U1GdvThLR2NcWiVD2O4L88KZsPz+8xjow="
   },
   "sonnet": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/sonnet-6.9.0.tar.xz",
-    "hash": "sha256-FY84r0WWduz39du+OQFOv5v64pVXyhScHW/1V1ptYA0="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/sonnet-6.10.0.tar.xz",
+    "hash": "sha256-mcC8pWNZT9EV8x8YrTJkdwBGKQxmld7Q0qo8Lt2w1Lc="
   },
   "syndication": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/syndication-6.9.0.tar.xz",
-    "hash": "sha256-ZCZCxMB/2gvGMUywhgI3CxbCkPNEY9L0TUTw5aa/scI="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/syndication-6.10.0.tar.xz",
+    "hash": "sha256-p0PFJegG5fB7W3snz+NIghALIStNhG5mHGGieuE5YzA="
   },
   "syntax-highlighting": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/syntax-highlighting-6.9.0.tar.xz",
-    "hash": "sha256-1v0HAg7leRdRehwDvfNuZhsIPIRVxInPlK13qQ7CnHA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/syntax-highlighting-6.10.0.tar.xz",
+    "hash": "sha256-tbXjQ/8nvFyVvgBR1WBt/LMpX4NYMOf8bayNKGOJFpk="
   },
   "threadweaver": {
-    "version": "6.9.0",
-    "url": "mirror://kde/stable/frameworks/6.9/threadweaver-6.9.0.tar.xz",
-    "hash": "sha256-0kkYHSGqia1vUQjbOxiMJclBXJg0EQ+NFfa6st85wZA="
+    "version": "6.10.0",
+    "url": "mirror://kde/stable/frameworks/6.10/threadweaver-6.10.0.tar.xz",
+    "hash": "sha256-E2pjajPM+po3Wi4e5QN2CgqRAAK5cr4O7yA1LrEGu4Q="
   }
 }
\ No newline at end of file
