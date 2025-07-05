From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lightning-terminal: 0.14.1-alpha -> 0.15.0-alpha
Date: Sat, 05 Jul 2025 17:42:00 +0000
Message-ID: <422751.patch.23ab7d05b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <422751@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751/commits/23ab7d05b2ff6636dbf872b5b70c4ba156d4c8df
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index a5fdb18c61cd..0d14db4f9380 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -22,12 +22,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.14.1-alpha";
+  version = "0.15.0-alpha";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-sv/NsjAAF0vwD2xjRuGwHwV0L1gjCFQEw0SVp14Zyz0=";
+    hash = "sha256-g+pf2o0JFEFny/w5yn9KQswajw3gEBTPQjBY5ocdk0k=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -40,7 +40,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-Gbx4uz6q9Ef4QNv6DpIoCACjhT66iZ7GPNpd/g9MgKQ=";
+  vendorHash = "sha256-eGqM0cIC55/bZB1rcD9fKZ/CrP6w3HCZyZvFeUWnDZo=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -166,7 +166,7 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-ulOgKQRLG4cRi1N1DajmbZ0L7d08g5cYDA9itXu+Esw=";
+      hash = "sha256-FYRWyZxTPo4YwN5AiXsuubZoCVRcOeCrsUU/+ON4gx4=";
     };
 
     # Remove this command from package.json. It requires Git and it is not
