From: "Ariel" <miragearhitect@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotatsu-dl: fix at v 0.5
Date: Tue, 21 Jan 2025 15:27:39 +0000
Message-ID: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
In-Reply-To: <375562@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562/commits/541a8b66e6ee8f8e1cf503802cc49118eacd3a67
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the hash to the right one
---
 pkgs/by-name/ko/kotatsu-dl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
index bd6792cd193d..992f6792ba84 100644
--- a/pkgs/by-name/ko/kotatsu-dl/package.nix
+++ b/pkgs/by-name/ko/kotatsu-dl/package.nix
@@ -6,7 +6,7 @@ pkgs.stdenv.mkDerivation rec {
 
   src = pkgs.fetchurl {
     url = "https://github.com/KotatsuApp/kotatsu-dl/releases/download/v${version}/kotatsu-dl.jar";
-    sha256 = "sha256-KwVm4+fe7wCP2J4ikOYyDRfXwyqi+ZfjDh0a5lmqFpA=";
+    sha256 = "sha256-GI/PLt8wbVs2R78PbQg/9/Rea33j6CFQjuqhYIQGimM=";
   };
 
   # Skip the unpackPhase since it's just a JAR file, not an archive
