From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] git-sync: use `makeBinaryWrapper`
Date: Thu, 26 Jun 2025 16:47:57 +0000
Message-ID: <420280.patch.8a03e3479ff8@nixpkgs.nixlore.dev>
In-Reply-To: <420280@nixpkgs.nixlore.dev>
References: <420280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420280/commits/8a03e3479ff8f675a20dc9e4482d27830d991108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 096dc6bb269c..338d55af2fad 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -6,7 +6,7 @@
   git,
   gnugrep,
   gnused,
-  makeWrapper,
+  makeBinaryWrapper,
   inotify-tools,
   nix-update-script,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-7sCncPxVMiDGi1PSoFhA9emSY2Jit35/FaBbinCdS/A=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   dontBuild = true;
 
