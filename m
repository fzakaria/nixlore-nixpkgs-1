From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Frameworks 6.14.0 -> 6.14.1
Date: Mon, 07 Jul 2025 09:50:03 +0000
Message-ID: <423160.patch.13beb986b82f@nixpkgs.nixlore.dev>
In-Reply-To: <423160@nixpkgs.nixlore.dev>
References: <423160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423160/commits/13beb986b82f17f55c1cf02e8662ddca31c50270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a common Kirigami crasher and Chromium browsers being stuck
on startup for 60 seconds.

(cherry picked from commit 1a766944dcd0dbb4d0b925083f27521fd45e0902)
---
 pkgs/kde/generated/sources/frameworks.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 4201331259ff..485229137256 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -180,9 +180,9 @@
     "hash": "sha256-mwN0b9AIUEqW9Wnzetj/kCzHFJXn4SPao8beef8qzEU="
   },
   "kirigami": {
-    "version": "6.14.0",
-    "url": "mirror://kde/stable/frameworks/6.14/kirigami-6.14.0.tar.xz",
-    "hash": "sha256-Fixim6UOfa5EOe9QJyoMFQy6s3FBWn0esWDb42OPYZo="
+    "version": "6.14.1",
+    "url": "mirror://kde/stable/frameworks/6.14/kirigami-6.14.1.tar.xz",
+    "hash": "sha256-LJG04pUURPfW89at2W3EHGK/nb90eoWU1dL8kY0nMJ8="
   },
   "kitemmodels": {
     "version": "6.14.0",
@@ -290,9 +290,9 @@
     "hash": "sha256-JKzW0rhYK91q6b/KlyeKlnY+4YSmzey8Dc1k/U/COLI="
   },
   "kwallet": {
-    "version": "6.14.0",
-    "url": "mirror://kde/stable/frameworks/6.14/kwallet-6.14.0.tar.xz",
-    "hash": "sha256-p0d+Tl58y0NJHFoOzK32oz6WIIjVrzLEtrSqy5IPWeM="
+    "version": "6.14.1",
+    "url": "mirror://kde/stable/frameworks/6.14/kwallet-6.14.1.tar.xz",
+    "hash": "sha256-70gr4tUhH3EdV4qh0fN/ceZBpqUv034RMn4ZkV/UISc="
   },
   "kwidgetsaddons": {
     "version": "6.14.0",
