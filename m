From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: 4.14.3 -> 4.14.4
Date: Sat, 12 Dec 2026 10:32:53 +0000
Message-ID: <601235.patch.6ebd9ce5ea45@nixpkgs.nixlore.dev>
In-Reply-To: <601235@nixpkgs.nixlore.dev>
References: <601235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601235/commits/6ebd9ce5ea45b18e6261ee9217dd72ffac3a88f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index e16badf5a442..06aae208b92c 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccache";
-  version = "4.14.3";
+  version = "4.14.4";
 
   src = fetchFromGitHub {
     owner = "ccache";
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
         exit 1
       fi
     '';
-    hash = "sha256-Av+tpeJBnwZqqX4Ag6Kwpnby4mTgMH91+Y4WLLur/Iw=";
+    hash = "sha256-tfBGCdEFnwT91JgCVpetyXMEZDXkYhEXfequEu+tPC0=";
   };
 
   outputs = [
