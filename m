From: =?utf-8?q?L=C3=A9o_Stefanesco?= <leo.lveb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.autosubst: 1.8 -> 1.9
Date: Fri, 02 Aug 2024 14:35:21 +0000
Message-ID: <331787.patch.799c9e3ae23a@nixpkgs.nixlore.dev>
In-Reply-To: <331787@nixpkgs.nixlore.dev>
References: <331787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331787/commits/799c9e3ae23ab9932e15e14dcf61b0bcbb7ca913
X-GitHub-Login: ineol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/autosubst/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
index 6f1f89ee6243..82e40e03e4a5 100644
--- a/pkgs/development/coq-modules/autosubst/default.nix
+++ b/pkgs/development/coq-modules/autosubst/default.nix
@@ -5,13 +5,13 @@ mkCoqDerivation {
 
   release."1.7".rev    = "v1.7";
   release."1.7".sha256 = "sha256-qoyteQ5W2Noxf12uACOVeHhPLvgmTzrvEo6Ts+FKTGI=";
-  release."1.8".rev    = "v1.8";
-  release."1.8".sha256 = "sha256-n0lD8D+tjqkDDjFiE4CggxczOPS5TkEnxpB3zEwWZ2I=";
+  release."1.9".rev    = "v1.9";
+  release."1.9".sha256 = "sha256-XiLZjMc+1iwRGOstfLm/WQRF6FTdX6oJr5urn3wmLlA=";
 
   inherit version;
   defaultVersion = with lib.versions; lib.switch coq.coq-version [
     { case = range "8.10" "8.13"; out = "1.7"; }
-    { case = range "8.14" "8.18"; out = "1.8"; }
+    { case = range "8.14" "8.20"; out = "1.9"; }
   ] null;
 
   propagatedBuildInputs = [ mathcomp-ssreflect ];
