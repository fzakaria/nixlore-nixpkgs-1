From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch: 3.5.0 -> 3.10.1
Date: Sat, 10 May 2025 02:51:26 +0000
Message-ID: <405763.patch.bde9976a8d3f@nixpkgs.nixlore.dev>
In-Reply-To: <405763@nixpkgs.nixlore.dev>
References: <405763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405763/commits/bde9976a8d3f7374d818b4ac72919708b5c39623
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensearch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensearch/package.nix b/pkgs/by-name/op/opensearch/package.nix
index a9a06da64dad..09b8634b5e46 100644
--- a/pkgs/by-name/op/opensearch/package.nix
+++ b/pkgs/by-name/op/opensearch/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opensearch";
-  version = "3.5.0";
+  version = "3.10.1";
 
   src = fetchurl {
     url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${finalAttrs.version}/opensearch-${finalAttrs.version}-linux-x64.tar.gz";
-    hash = "sha256-0d6TQU1LTE983CsYbaK4fNuC86VAx23XD2xR6y2NuHw=";
+    hash = "sha256-f01Pp2RmG5CVs5r68AJJz33ntOT6vjj5hOlL6Tr3g0g=";
   };
 
   nativeBuildInputs = [
