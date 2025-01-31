From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yed: 3.24 -> 3.25
Date: Fri, 31 Jan 2025 00:44:07 +0000
Message-ID: <378167.patch.6d79e0f632c5@nixpkgs.nixlore.dev>
In-Reply-To: <378167@nixpkgs.nixlore.dev>
References: <378167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378167/commits/6d79e0f632c5c5d595a66994ea813b777ec46630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
index 39f81c922140..0b3a56ef9e38 100644
--- a/pkgs/by-name/ye/yed/package.nix
+++ b/pkgs/by-name/ye/yed/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yEd";
-  version = "3.24";
+  version = "3.25";
 
   src = fetchzip {
     url = "https://www.yworks.com/resources/yed/demo/${pname}-${version}.zip";
-    sha256 = "sha256-4aotsOippuKUucweWERtqm/5pz2gwW1Sue48KPisQ0I=";
+    sha256 = "sha256-6Z24XmFPK+aomO7hImN4AdN08kjOsyn9PvHToyQj8sk=";
   };
 
   nativeBuildInputs = [
