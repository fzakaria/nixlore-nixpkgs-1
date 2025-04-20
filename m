From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sirikali: 1.8.1 -> 1.8.2
Date: Sun, 20 Apr 2025 19:22:46 +0000
Message-ID: <400375.patch.b6a3916fb700@nixpkgs.nixlore.dev>
In-Reply-To: <400375@nixpkgs.nixlore.dev>
References: <400375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400375/commits/b6a3916fb700a5063ea2e4ed880e00786e99f68a
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirikali/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
index 76ebeae80949..53bd8d93395c 100644
--- a/pkgs/by-name/si/sirikali/package.nix
+++ b/pkgs/by-name/si/sirikali/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sirikali";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "mhogomchungu";
     repo = "sirikali";
     rev = version;
-    hash = "sha256-YGMmDatTKjhORTisX9kTVrpIWo6j0YkxZsDLJXga6ho=";
+    hash = "sha256-rfmWtbPYtkaGemeStMWwA6JllOkDiHMftSfmirtAOEQ=";
   };
 
   buildInputs =
