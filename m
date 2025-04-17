From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] kdePackages: update licensing
Date: Thu, 17 Apr 2025 11:38:36 +0000
Message-ID: <399446.patch.a510ad1bb6ec@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/a510ad1bb6ec574070aa489b68cb4c16c304e452
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/licenses.json | 77 ++++++++++++++++++++++++--------
 1 file changed, 59 insertions(+), 18 deletions(-)

diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index 9d0ae1ea165b..ac93447a1295 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -6,6 +6,7 @@
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
     "LGPL-3.0-only",
+    "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "akonadi": [
@@ -252,7 +253,9 @@
     "GPL-2.0-or-later",
     "GPL-3.0-only",
     "LGPL-2.0-or-later",
+    "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-Qt-Commercial",
     "MIT"
   ],
   "breeze-grub": [
@@ -372,6 +375,7 @@
     "GPL-2.0-only",
     "GPL-2.0-or-later",
     "GPL-3.0-only",
+    "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-GPL"
   ],
   "drkonqi": [
@@ -530,7 +534,6 @@
   "kaccounts-providers": [
     "CC0-1.0",
     "GPL-2.0-or-later",
-    "GPL-3.0-or-later",
     "LGPL-2.0-or-later"
   ],
   "kactivitymanagerd": [
@@ -553,7 +556,8 @@
   ],
   "kajongg": [
     "CC0-1.0",
-    "GPL-2.0"
+    "GPL-2.0",
+    "GPL-2.0-only"
   ],
   "kalarm": [
     "BSD-3-Clause",
@@ -951,6 +955,7 @@
     "GPL-3.0-only",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
@@ -1096,6 +1101,7 @@
     "CC0-1.0",
     "GPL-3.0-or-later",
     "LGPL-2.1-only",
+    "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
@@ -1130,7 +1136,8 @@
   ],
   "kget": [
     "BSD-3-Clause",
-    "CC0-1.0"
+    "CC0-1.0",
+    "LGPL-3.0-or-later"
   ],
   "kglobalaccel": [
     "CC0-1.0",
@@ -1174,11 +1181,8 @@
   "khangman": [
     "BSD-2-Clause",
     "CC0-1.0",
-    "GPL-2.0-only",
     "GPL-2.0-or-later",
-    "GPL-3.0-only",
-    "LGPL-2.1-or-later",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LGPL-2.1-or-later"
   ],
   "khealthcertificate": [
     "Apache-2.0",
@@ -1203,7 +1207,6 @@
   ],
   "ki18n": [
     "BSD-3-Clause",
-    "BSD-3-clause",
     "CC0-1.0",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -1430,7 +1433,6 @@
     "GPL-2.0-or-later",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
-    "LGPL-2.1-only",
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LGPL-3.0-or-later",
@@ -1510,6 +1512,7 @@
     "GPL-2.0-or-later"
   ],
   "kmix": [
+    "BSD-2-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later"
   ],
@@ -1557,6 +1560,7 @@
     "LicenseRef-KDE-Accepted-GPL"
   ],
   "knotifications": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
     "CC0-1.0",
     "LGPL-2.0-only",
@@ -1589,7 +1593,13 @@
     "GPL-2.0-or-later"
   ],
   "kolourpaint": [
-    "CC0-1.0"
+    "BSD-2-Clause",
+    "CC0-1.0",
+    "LGPL-2.0-only",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kompare": [
     "CC0-1.0",
@@ -1698,7 +1708,8 @@
   "kpackage": [
     "CC0-1.0",
     "GPL-2.0-or-later",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-or-later"
   ],
   "kparts": [
     "CC0-1.0",
@@ -1822,9 +1833,6 @@
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
-  "kross-interpreters": [
-    "CC0-1.0"
-  ],
   "kruler": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -1910,8 +1918,13 @@
     "GPL-2.0-or-later"
   ],
   "kstatusnotifieritem": [
+    "BSD-2-Clause",
     "CC0-1.0",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "ksudoku": [
     "BSD-3-Clause",
@@ -1988,6 +2001,7 @@
   "ktrip": [
     "BSD-2-Clause",
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
@@ -2015,8 +2029,12 @@
     "LGPL-2.0-or-later"
   ],
   "kunitconversion": [
+    "BSD-2-Clause",
     "CC0-1.0",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kuserfeedback": [
     "BSD-3-Clause",
@@ -2074,10 +2092,12 @@
     "LGPL-2.1-or-later"
   ],
   "kweathercore": [
+    "BSD-2-Clause",
     "CC0-1.0",
     "LGPL-2.0-or-later"
   ],
   "kwidgetsaddons": [
+    "BSD-2-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later",
     "LGPL-2.0-only",
@@ -2194,6 +2214,7 @@
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "libkleo": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
     "CC0-1.0",
     "GCC-exception-3.1",
@@ -2534,9 +2555,13 @@
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "plasma-browser-integration": [
+    "BSD-2-Clause",
     "CC0-1.0",
+    "GPL-2.0-only",
     "GPL-2.0-or-later",
+    "GPL-3.0-only",
     "GPL-3.0-or-later",
+    "LicenseRef-KDE-Accepted-GPL",
     "MIT"
   ],
   "plasma-desktop": [
@@ -2716,10 +2741,13 @@
   "plasma5support": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-2.0-only",
     "GPL-2.0-or-later",
+    "GPL-3.0-only",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
-    "LGPL-2.1-or-later"
+    "LGPL-2.1-or-later",
+    "LicenseRef-KDE-Accepted-GPL"
   ],
   "plasmatube": [
     "CC-BY-SA-4.0",
@@ -2727,6 +2755,7 @@
     "GPL-2.0-only",
     "GPL-3.0-only",
     "GPL-3.0-or-later",
+    "LGPL-2.0-or-later",
     "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
@@ -2812,6 +2841,14 @@
     "LicenseRef-Qt-Commercial",
     "MIT"
   ],
+  "qrca": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "GPL-3.0-or-later",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-or-later"
+  ],
   "rocs": [
     "BSD-2-Clause",
     "CC0-1.0",
@@ -2874,7 +2911,10 @@
     "GPL-2.0-or-later",
     "GPL-3.0-only",
     "LGPL-2.0-or-later",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "spectacle": [
     "BSD-3-Clause",
@@ -2976,6 +3016,7 @@
     "GPL-2.0-or-later",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
+    "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL",
     "MIT"
