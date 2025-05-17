From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlspool: 0.9.7 -> 0.9.6
Date: Sat, 17 May 2025 12:46:09 +0000
Message-ID: <407931.patch.83276e4f1490@nixpkgs.nixlore.dev>
In-Reply-To: <407931@nixpkgs.nixlore.dev>
References: <407931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407931/commits/83276e4f14906b2d6cd41a1e2f762faa50df8167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlspool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
index 4671c258b5ef..1964009e386e 100644
--- a/pkgs/by-name/tl/tlspool/package.nix
+++ b/pkgs/by-name/tl/tlspool/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlspool";
-  version = "0.9.7";
+  version = "0.9.6";
 
   src = fetchFromGitLab {
     owner = "arpa2";
     repo = "tlspool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nODnRoFlgCTtBjPief9SkVlLgD3g+2zbwM0V9pt3Crk=";
+    hash = "sha256-cscA7204nONYyuthDoVOlVwN1AW2EtvSamXpqjAAaqY=";
   };
 
   strictDeps = true;
