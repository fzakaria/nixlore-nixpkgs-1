From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyflyby: 1.9.8 -> 1.9.10
Date: Fri, 13 Dec 2024 04:37:52 +0000
Message-ID: <364794.patch.2796a3fe3d55@nixpkgs.nixlore.dev>
In-Reply-To: <364794@nixpkgs.nixlore.dev>
References: <364794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364794/commits/2796a3fe3d55e8c787a65830ac8a46d736886906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index d01a3716458e..ee3957c3248a 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "1.9.8";
+  version = "1.9.10";
 in
 python3.pkgs.buildPythonApplication rec {
   inherit version;
@@ -14,8 +14,8 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "deshaw";
     repo = "pyflyby";
-    rev = "refs/tags/${version}";
-    hash = "sha256-lMOLdPirPrld/DfX7YPdFJ+4K451aATz4vql4z+lLO0=";
+    tag = version;
+    hash = "sha256-Q0Z429DUB0PpPNGajuMQBi4K6cotAC8hXP1bo69O7y8=";
   };
 
   build-system = with python3.pkgs; [
