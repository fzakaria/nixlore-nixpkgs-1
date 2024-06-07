From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edge-runtime: 1.53.3 -> 1.53.4
Date: Fri, 07 Jun 2024 05:32:46 +0000
Message-ID: <317919.patch.81641e04a02c@nixpkgs.nixlore.dev>
In-Reply-To: <317919@nixpkgs.nixlore.dev>
References: <317919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317919/commits/81641e04a02cf11d17b943a8354e73d7d5dbbb07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/edge-runtime/Cargo.lock  | 2 ++
 pkgs/development/web/edge-runtime/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/edge-runtime/Cargo.lock b/pkgs/development/web/edge-runtime/Cargo.lock
index d21116d0f79b..6f3f1aa872b0 100644
--- a/pkgs/development/web/edge-runtime/Cargo.lock
+++ b/pkgs/development/web/edge-runtime/Cargo.lock
@@ -1956,6 +1956,7 @@ dependencies = [
  "deno_core",
  "log",
  "serde",
+ "strum",
  "tokio",
  "uuid",
 ]
@@ -4795,6 +4796,7 @@ name = "sb_module_loader"
 version = "0.1.0"
 dependencies = [
  "anyhow",
+ "base64 0.21.7",
  "deno_ast",
  "deno_core",
  "deno_fs",
diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
index 07d7cb59785d..cae336b3b081 100644
--- a/pkgs/development/web/edge-runtime/default.nix
+++ b/pkgs/development/web/edge-runtime/default.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "edge-runtime";
-  version = "1.53.3";
+  version = "1.53.4";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
     owner = "supabase";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-eGFLwypLgoTKUapG3kbI9J9jSyR39JtKgM0dwtkR9zk=";
+    hash = "sha256-sDgGfQiAUuI+JaF0BRB5lwvjbWWIoTV/k/tbQsBBc4E=";
     fetchSubmodules = true;
   };
 
