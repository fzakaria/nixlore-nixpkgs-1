From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] xfce.parole: 4.18.1 -> 4.18.2
Date: Sat, 28 Dec 2024 09:53:11 +0000
Message-ID: <368767.patch.cad618f82ab3@nixpkgs.nixlore.dev>
In-Reply-To: <368767@nixpkgs.nixlore.dev>
References: <368767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368767/commits/cad618f82ab365c40288a32a2b0745f9fbb96a6f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/parole/-/compare/parole-4.18.1...parole-4.18.2
---
 pkgs/desktops/xfce/applications/parole/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/parole/default.nix b/pkgs/desktops/xfce/applications/parole/default.nix
index 4d2f5bfe80bf..c6ec0f2be8e3 100644
--- a/pkgs/desktops/xfce/applications/parole/default.nix
+++ b/pkgs/desktops/xfce/applications/parole/default.nix
@@ -18,14 +18,9 @@
 mkXfceDerivation {
   category = "apps";
   pname = "parole";
-  version = "4.18.1";
+  version = "4.18.2";
 
-  sha256 = "sha256-g+Wy90tHpCeylbU7aUa8578ehmuyWI5WlCK7YdJKlNQ=";
-
-  postPatch = ''
-    substituteInPlace src/plugins/mpris2/Makefile.am \
-      --replace GST_BASE_CFLAGS GST_VIDEO_CFLAGS
-  '';
+  sha256 = "sha256-C4dGiMYn51YuASsQeQs3Cbc+KkPqcOrsCMS+dYfP+Ps=";
 
   buildInputs = with gst_all_1; [
     dbus
