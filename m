From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forkstat: 0.03.02 -> 0.04.00
Date: Wed, 16 Apr 2025 13:58:58 +0000
Message-ID: <399224.patch.d6c161d1a608@nixpkgs.nixlore.dev>
In-Reply-To: <399224@nixpkgs.nixlore.dev>
References: <399224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399224/commits/d6c161d1a6084c620a4b30068a69cdb77ab59627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forkstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forkstat/package.nix b/pkgs/by-name/fo/forkstat/package.nix
index c80d47b55e45..9c5d947ea9af 100644
--- a/pkgs/by-name/fo/forkstat/package.nix
+++ b/pkgs/by-name/fo/forkstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "forkstat";
-  version = "0.03.02";
+  version = "0.04.00";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "forkstat";
     rev = "V${version}";
-    hash = "sha256-lwJIs5knNzkwgIkSdMSVVtrzqnxGy6uOTKsBDkS3xy4=";
+    hash = "sha256-HHyGjhu8yaBvDncloW8ST2L4iUU2ik2ydW1z9pFhfrw=";
   };
 
   installFlags = [
