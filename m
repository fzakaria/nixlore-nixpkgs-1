From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ideamaker: 5.1.4.8480 -> 5.2.2.8570
Date: Sun, 09 Mar 2025 15:35:53 +0000
Message-ID: <388453.patch.1a6b5d8f3686@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/1a6b5d8f36869f67059a4989d3623fa70b7fa357
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 67d2b835e012..1711200a3c8a 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -26,7 +26,7 @@
 }:
 let
   pname = "ideamaker";
-  version = "5.1.4.8480";
+  version = "5.2.2.8570";
   semver = lib.strings.concatStringsSep "." (lib.lists.init (builtins.splitVersion version));
   description = "Raise3D's 3D slicer software";
 in
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   inherit pname version;
   src = fetchurl {
     url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${version}-ubuntu_amd64.deb";
-    hash = "sha256-vOiHqdegFHqA1PYYvtXBQSIl+OVq2oyAT80ZFtaIxl8=";
+    hash = "sha256-kXcgVuuPTMWoOCrEztiedJrZrTbFx1xHyzzh4y2b0UA=";
   };
 
   nativeBuildInputs = [
