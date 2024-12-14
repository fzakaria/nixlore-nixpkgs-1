From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: part-db
Date: Sat, 14 Dec 2024 19:56:30 +0000
Message-ID: <364907.c2543327444@nixpkgs.nixlore.dev>
In-Reply-To: <364907@nixpkgs.nixlore.dev>
References: <364907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364907#issuecomment-2543327444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this patch

```diff
diff --git a/composer.json b/composer.json
index 0659f2ee..05e08017 100644
--- a/composer.json
+++ b/composer.json
@@ -1,4 +1,6 @@
 {
+    "name": "part-db/part-db-server",
+    "description": "Part-DB is an Open source inventory management system for your electronic components",
     "type": "project",
     "license": "AGPL-3.0-or-later",
     "require": {
diff --git a/composer.lock b/composer.lock
index 614a35f7..e0c949eb 100644
--- a/composer.lock
+++ b/composer.lock
@@ -4,7 +4,7 @@
         "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
         "This file is @generated automatically"
     ],
-    "content-hash": "465fa2ab7f9f8dad2b8cfbeaa640c136",
+    "content-hash": "cec123f8cbf51820ba08c5c69ec2ded4",
     "packages": [
         {
             "name": "amphp/amp",
@@ -19278,9 +19278,9 @@
         "ext-json": "*",
         "ext-mbstring": "*"
     },
-    "platform-dev": [],
+    "platform-dev": {},
     "platform-overrides": {
         "php": "8.1.0"
     },
-    "plugin-api-version": "2.3.0"
+    "plugin-api-version": "2.6.0"
 }
```
