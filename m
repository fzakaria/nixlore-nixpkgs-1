From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-docutils: 0.20.0.20240308 -> 0.20.0.20240309
Date: Sat, 09 Mar 2024 14:05:27 +0000
Message-ID: <294505.patch.bf7b7a0398c6@nixpkgs.nixlore.dev>
In-Reply-To: <294505@nixpkgs.nixlore.dev>
References: <294505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294505/commits/bf7b7a0398c610494cf8bd7d1ab77b13d8e37035
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-docutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-docutils/default.nix b/pkgs/development/python-modules/types-docutils/default.nix
index 8726d18bdabf..22c4dc6ce35f 100644
--- a/pkgs/development/python-modules/types-docutils/default.nix
+++ b/pkgs/development/python-modules/types-docutils/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "types-docutils";
-  version = "0.20.0.20240308";
+  version = "0.20.0.20240309";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-djDh9+aBlyJOaDSvrVEuhmGOB55zeAoVr4PZCjhO/JA=";
+    hash = "sha256-zVFHAoE7pBPJATT+2tlBayy46viAFot2mnB9b80VnwU=";
   };
 
   nativeBuildInputs = [
