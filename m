From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flips: 196 -> 198
Date: Sat, 08 Mar 2025 19:31:48 +0000
Message-ID: <388275.patch.75ed6a985431@nixpkgs.nixlore.dev>
In-Reply-To: <388275@nixpkgs.nixlore.dev>
References: <388275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388275/commits/75ed6a985431ff9dc52618952c965fdcd983f06f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index 3f87a8a75e39..6ba965db41c2 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flips";
-  version = "196";
+  version = "198";
 
   src = fetchFromGitHub {
     owner = "Alcaro";
     repo = "Flips";
     tag = "v${version}";
-    hash = "sha256-lQ88Iz607AcVzvN/jLGhOn7qiRe9pau9oQcLMt7JIT8=";
+    hash = "sha256-zYGDcUbtzstk1sTKgX2Mna0rzH7z6Dic+OvjZLI1umI=";
   };
 
   nativeBuildInputs = [
