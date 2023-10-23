From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Automated rfc145 migration for comments into doc-comments
Date: Mon, 23 Oct 2023 17:21:23 +0000
Message-ID: <262987.patch.f0efec9cacfa@nixpkgs.nixlore.dev>
In-Reply-To: <262987@nixpkgs.nixlore.dev>
References: <262987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262987/commits/f0efec9cacfa9aef98a3c70fda2753b9825e262f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix            | 2 +-
 lib/tests/misc.nix         | 2 +-
 lib/tests/modules/docs.nix | 2 +-
 lib/tests/systems.nix      | 9 ++++++++-
 4 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index e6e6aaa983d5..8028aaefb2aa 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -1,4 +1,4 @@
-/*
+/**
   Library of low-level helper functions for nix expressions.
 
   Please implement (mostly) exhaustive unit tests
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index ef2d74b63162..85ac6dcaa1b5 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -270,7 +270,7 @@ runTests {
     '';
   };
 
-  /*
+  /**
     testOr = {
       expr = or true false;
       expected = true;
diff --git a/lib/tests/modules/docs.nix b/lib/tests/modules/docs.nix
index 66d705da9609..2245512c2625 100644
--- a/lib/tests/modules/docs.nix
+++ b/lib/tests/modules/docs.nix
@@ -1,4 +1,4 @@
-/*
+/**
   A basic documentation generating module.
   Declares and defines a `docs` option, suitable for making assertions about
   the extraction "phase" of documentation generation.
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 236ee20727e6..5bc02fa66ac4 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -10,7 +10,7 @@ let
     expected = lib.sort lib.lessThan y;
   };
 
-  /*
+  /**
     Try to convert an elaborated system back to a simple string. If not possible,
     return null. So we have the property:
 
@@ -19,6 +19,13 @@ let
 
     NOTE: This property is not guaranteed when `sys` was elaborated by a different
           version of Nixpkgs.
+
+
+    # Inputs
+
+    `sys`
+
+    : 1\. Function argument
   */
   toLosslessStringMaybe =
     sys:
