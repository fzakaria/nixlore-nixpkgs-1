From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] doc: do not support underscore in section ids
Date: Mon, 07 Apr 2025 20:45:22 +0000
Message-ID: <396914.patch.f5b20a47129f@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/f5b20a47129f3159f89a1292c62e9181799ae13d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/module-system/module-system.chapter.md |  6 +++---
 doc/redirects.json                         | 12 ++++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index 16d32f1d9f63..9849b1442a0e 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -105,16 +105,16 @@ The real work of module evaluation happens while computing the values in `config
 If you do reference multiple `config` (or `options`) from before and after `extendModules`, evaluation performance is the same as with multiple `evalModules` invocations, because the new modules' ability to override existing configuration fundamentally requires constructing a new `config` and `options` fixpoint.
 :::
 
-#### `_module` {#module-system-lib-evalModules-return-value-\_module}
+#### `_module` {#module-system-lib-evalModules-return-value--module}
 
 A portion of the configuration tree which is elided from `config`.
 
 <!-- TODO: when markdown migration is complete, make _module docs visible again and reference _module docs. Maybe move those docs into this chapter? -->
 
-#### `_type` {#module-system-lib-evalModules-return-value-\_type}
+#### `_type` {#module-system-lib-evalModules-return-value--type}
 
 A nominal type marker, always `"configuration"`.
 
-#### `class` {#module-system-lib-evalModules-return-value-\_configurationClass}
+#### `class` {#module-system-lib-evalModules-return-value--configurationClass}
 
 The [`class` argument](#module-system-lib-evalModules-param-class).
diff --git a/doc/redirects.json b/doc/redirects.json
index 96509af7016b..9ec8f7a6c96b 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -181,14 +181,14 @@
   "module-system-lib-evalModules-return-value-extendModules": [
     "index.html#module-system-lib-evalModules-return-value-extendModules"
   ],
-  "module-system-lib-evalModules-return-value-_module": [
-    "index.html#module-system-lib-evalModules-return-value-_module"
+  "module-system-lib-evalModules-return-value--module": [
+    "index.html#module-system-lib-evalModules-return-value--module"
   ],
-  "module-system-lib-evalModules-return-value-_type": [
-    "index.html#module-system-lib-evalModules-return-value-_type"
+  "module-system-lib-evalModules-return-value--type": [
+    "index.html#module-system-lib-evalModules-return-value--type"
   ],
-  "module-system-lib-evalModules-return-value-_configurationClass": [
-    "index.html#module-system-lib-evalModules-return-value-_configurationClass"
+  "module-system-lib-evalModules-return-value--configurationClass": [
+    "index.html#module-system-lib-evalModules-return-value--configurationClass"
   ],
   "part-stdenv": ["index.html#part-stdenv"],
   "chap-stdenv": ["index.html#chap-stdenv"],
