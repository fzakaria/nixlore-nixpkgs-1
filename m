From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_007/100]_gnome-builder:_45.alpha_=E2=86=92_45.beta?=
Date: Tue, 21 Nov 2023 19:49:55 +0000
Message-ID: <269032.patch.84d3decae306@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/84d3decae3069b9a5f201a980e21ae3d1add285f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-builder/-/compare/45.alpha...45.beta

Requires sysprof-6.

https://github.com/GNOME/gnome-builder/commit/e3f0cd3ee17118821086704b1fd32ed273c09353

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/editors/gnome-builder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index 90dc13281593..4d177847adfb 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -41,13 +41,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-builder";
-  version = "45.alpha";
+  version = "45.beta";
 
   outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "deXuoLWcFYtIaxDmwU0hSwzrYxmKgzEr0pvp3UVQ7mE=";
+    sha256 = "FsWu7oWP9uRnY6mvqGXay2YcMcrGwpDS+42J6gmhqy0=";
   };
 
   patches = [
