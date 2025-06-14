From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight-pointer: 1.1.3 -> 1.2
Date: Sat, 14 Jun 2025 14:07:16 +0000
Message-ID: <416699.patch.bd07002882fc@nixpkgs.nixlore.dev>
In-Reply-To: <416699@nixpkgs.nixlore.dev>
References: <416699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416699/commits/bd07002882fc0f0f4219f71446eb685bd636e192
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highlight-pointer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
index a13d4b23791d..820a2dafa15f 100644
--- a/pkgs/by-name/hi/highlight-pointer/package.nix
+++ b/pkgs/by-name/hi/highlight-pointer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highlight-pointer";
-  version = "1.1.3";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "swillner";
     repo = "highlight-pointer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mz9gXAtrtSV0Lapx8xBOPljuF+HRgDaF2DKCDrHXQa8=";
+    hash = "sha256-Og09/RmLWtzVAMs79Z4eDuXWg4w2kZfXyX8K7CowFaU=";
   };
 
   buildInputs = [
