From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tclreadline: 2.4.0 -> 2.4.1
Date: Thu, 20 Feb 2025 14:57:28 +0000
Message-ID: <383669.patch.04bb69cd2a9c@nixpkgs.nixlore.dev>
In-Reply-To: <383669@nixpkgs.nixlore.dev>
References: <383669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383669/commits/04bb69cd2a9c2dffad7b3ebba966afb107cf1dca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca49a1389e32f870b4a60043afdd1098ebddc963)
---
 .../tcl-modules/by-name/tc/tclreadline/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
index 90c8fa7f3e6c..c0321c734f04 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
@@ -12,13 +12,13 @@
 
 mkTclDerivation rec {
   pname = "tclreadline";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclreadline";
     rev = "v${version}";
-    sha256 = "sha256-rB2bR0yu/ZFf/WOgo1LeLmciaQA42/LulnqSczmzea8=";
+    sha256 = "sha256-6FIQJsAm28jPIfNG+7xsMlCJSLw9JStOVzDemw2P+EI=";
   };
 
   nativeBuildInputs = [
