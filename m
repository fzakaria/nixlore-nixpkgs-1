From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] git-sync: 0-unstable-2024-11-30 -> 0-unstable-2025-06-26
Date: Thu, 26 Jun 2025 16:47:56 +0000
Message-ID: <420280.patch.5935b3e142b1@nixpkgs.nixlore.dev>
In-Reply-To: <420280@nixpkgs.nixlore.dev>
References: <420280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420280/commits/5935b3e142b1b473fe89c5e875760c81d8e965e8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 3b4f43dc1f23..096dc6bb269c 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "git-sync";
-  version = "0-unstable-2024-11-30";
+  version = "0-unstable-2025-06-26";
 
   src = fetchFromGitHub {
     owner = "simonthum";
     repo = "git-sync";
-    rev = "7242291edf543ecc1bb9de8f47086bb69a5cb9f7";
-    hash = "sha256-t1NVgp+ELmTMK0N1fFFJCoKQd8mSYSMAIDG9+kNs3Ok=";
+    rev = "15af8a43cb4d8354f0b7e7c8d27e09587a9a3994";
+    hash = "sha256-7sCncPxVMiDGi1PSoFhA9emSY2Jit35/FaBbinCdS/A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
