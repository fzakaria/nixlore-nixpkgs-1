From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-file-utils: 0.27 -> 0.28
Date: Mon, 02 Dec 2024 12:37:56 +0000
Message-ID: <361070.patch.8bb6a928b4f2@nixpkgs.nixlore.dev>
In-Reply-To: <361070@nixpkgs.nixlore.dev>
References: <361070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361070/commits/8bb6a928b4f28ef1c60b206b237860008d5abbd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-file-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/desktop-file-utils/package.nix b/pkgs/by-name/de/desktop-file-utils/package.nix
index 3ad645e5068e..387a43b5ae89 100644
--- a/pkgs/by-name/de/desktop-file-utils/package.nix
+++ b/pkgs/by-name/de/desktop-file-utils/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "desktop-file-utils";
-  version = "0.27";
+  version = "0.28";
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/desktop-file-utils/releases/desktop-file-utils-${version}.tar.xz";
-    hash = "sha256-oIF985zjhbZiGIBAfFbx8pgWjAQMIDLO34jVt2r/6DY=";
+    hash = "sha256-RAHU4jHYQsLegkI5WnSjlcpGjNlvX2ENgi3zNZSJinA=";
   };
 
   nativeBuildInputs = [
