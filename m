From: "x0ba" <dax@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fonts: add github monaspace
Date: Thu, 16 Nov 2023 20:18:50 +0000
Message-ID: <267951.patch.42cf24146594@nixpkgs.nixlore.dev>
In-Reply-To: <267951@nixpkgs.nixlore.dev>
References: <267951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267951/commits/42cf241465947b4fbe79098058abda31b4b8c48b
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/monaspace/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
index f5f961cb8066..6b7d3c9bd6b9 100644
--- a/pkgs/data/fonts/monaspace/default.nix
+++ b/pkgs/data/fonts/monaspace/default.nix
@@ -7,7 +7,6 @@ stdenvNoCC.mkDerivation rec {
   src = fetchzip {
     url = "https://github.com/githubnext/monaspace/releases/download/v${version}/monaspace-v${version}.zip";
     sha256 = "sha256-H8NOS+pVkrY9DofuJhPR2OlzkF4fMdmP2zfDBfrk83A=";
-    stripRoot = false;
   };
 
   installPhase = ''
