From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qhexedit2: 0.8.9 -> 0.9.0
Date: Fri, 28 Feb 2025 02:58:29 +0000
Message-ID: <385711.patch.1abdb1f9b6a7@nixpkgs.nixlore.dev>
In-Reply-To: <385711@nixpkgs.nixlore.dev>
References: <385711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385711/commits/1abdb1f9b6a759beac89b68686ffaab992f138c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qh/qhexedit2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
index 990c227be3ba..9eca650e67aa 100644
--- a/pkgs/by-name/qh/qhexedit2/package.nix
+++ b/pkgs/by-name/qh/qhexedit2/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qhexedit2";
-  version = "0.8.9";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Simsys";
     repo = "qhexedit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qg8dyXwAsTVSx85Ad7UYhr4d1aTRG9QbvC0uyOMcY8g=";
+    hash = "sha256-GIBpdycuQ0F/rlyRznS02nE1kfR4GedZuTrGIwE9AoU=";
   };
 
   postPatch = ''
