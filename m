From: "Jan Weitz" <jan.weitz@dkb.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerpipe: 0.2.0 -> 0.3.0
Date: Fri, 17 May 2024 22:27:34 +0000
Message-ID: <312532.patch.13ebbe480df1@nixpkgs.nixlore.dev>
In-Reply-To: <312532@nixpkgs.nixlore.dev>
References: <312532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312532/commits/13ebbe480df1c573722dcfed8a7f77db21a3aa74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfbfcaa82612def3fd4ea581ec1edcfbd02b68c6)
---
 pkgs/by-name/po/powerpipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/powerpipe/package.nix b/pkgs/by-name/po/powerpipe/package.nix
index 533c0eadbb28..007ded352267 100644
--- a/pkgs/by-name/po/powerpipe/package.nix
+++ b/pkgs/by-name/po/powerpipe/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "powerpipe";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "powerpipe";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UvtPtH68Y1hY+3GeVJVgW/za+c568A9th8boSAnhw1A=";
+    hash = "sha256-lG2MYLb/8bv8SOLPZvZNtf5WM1qOJWEBTpLU2MzPbLs=";
   };
 
-  vendorHash = "sha256-vX7V2iGu1Jlv+OlCa/TRNTql+1H9kPl92zQVwI1e9sU=";
+  vendorHash = "sha256-K8SfPWn4IGQNPdax0Qe4KD+XttvDe2xj361zz55u6tA=";
   proxyVendor = true;
 
   nativeBuildInputs = [
