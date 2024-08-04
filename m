From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cbor-diag: 0.8.7 -> 0.8.8
Date: Sun, 04 Aug 2024 13:16:58 +0000
Message-ID: <332241.patch.c97ce2ac5476@nixpkgs.nixlore.dev>
In-Reply-To: <332241@nixpkgs.nixlore.dev>
References: <332241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332241/commits/c97ce2ac54766517ef8c4eee796b4000220053ff
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cbor-diag/Gemfile.lock | 6 +++---
 pkgs/development/tools/cbor-diag/gemset.nix   | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/cbor-diag/Gemfile.lock b/pkgs/development/tools/cbor-diag/Gemfile.lock
index 27d74a07d515..4a4fc73d4b32 100644
--- a/pkgs/development/tools/cbor-diag/Gemfile.lock
+++ b/pkgs/development/tools/cbor-diag/Gemfile.lock
@@ -3,7 +3,7 @@ GEM
   specs:
     cbor-canonical (0.1.2)
     cbor-deterministic (0.1.3)
-    cbor-diag (0.8.7)
+    cbor-diag (0.8.8)
       cbor-canonical
       cbor-deterministic
       cbor-packed
@@ -11,7 +11,7 @@ GEM
       neatjson
       treetop (~> 1)
     cbor-packed (0.1.5)
-    json_pure (2.6.3)
+    json_pure (2.7.2)
     neatjson (0.10.5)
     polyglot (0.3.5)
     treetop (1.6.12)
@@ -24,4 +24,4 @@ DEPENDENCIES
   cbor-diag
 
 BUNDLED WITH
-   2.4.20
+   2.5.16
diff --git a/pkgs/development/tools/cbor-diag/gemset.nix b/pkgs/development/tools/cbor-diag/gemset.nix
index ffb06225bfb2..647be4ab6535 100644
--- a/pkgs/development/tools/cbor-diag/gemset.nix
+++ b/pkgs/development/tools/cbor-diag/gemset.nix
@@ -25,10 +25,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0rwd88xngbjamgydj9rg3wvgl53pfzhal2n702s9afa1yp8mjm51";
+      sha256 = "12gicnz857iin9lhbrigyqz4v8fan9lq4sd56rfcb2c7a8azvmz9";
       type = "gem";
     };
-    version = "0.8.7";
+    version = "0.8.8";
   };
   cbor-packed = {
     groups = ["default"];
@@ -45,10 +45,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0kn736pb52j8b9xxq6l8wqp2chs74aa14vfnp0rijjn086m8b4f3";
+      sha256 = "13b4dminf6znfwvj8d61w6dar9zrxnndrmiig19adbliv0haxmlr";
       type = "gem";
     };
-    version = "2.6.3";
+    version = "2.7.2";
   };
   neatjson = {
     groups = ["default"];
