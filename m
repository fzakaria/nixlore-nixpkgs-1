From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] keeweb: make overriding easier
Date: Fri, 30 Aug 2024 20:42:03 +0000
Message-ID: <338469.patch.6dc3fd448fa0@nixpkgs.nixlore.dev>
In-Reply-To: <338469@nixpkgs.nixlore.dev>
References: <338469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338469/commits/6dc3fd448fa03efc78086b5eeeb1947f55fc09b5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeweb/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 3e3171032ba4..cc1e24a3843d 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -14,7 +14,6 @@
   glibc,
   nss,
   udev,
-  xorg,
   gnome-keyring,
   mesa,
   gtk3,
@@ -22,6 +21,13 @@
   libsecret,
   libappindicator,
   xdotool,
+  libX11,
+  libXcomposite,
+  libXext,
+  libXrandr,
+  libXScrnSaver,
+  libXtst,
+  libxshmfence,
 }:
 let
   pname = "keeweb";
@@ -51,13 +57,13 @@ let
     libGL
     nss
     udev
-    xorg.libX11
-    xorg.libXcomposite
-    xorg.libXext
-    xorg.libXrandr
-    xorg.libXScrnSaver
-    xorg.libXtst
-    xorg.libxshmfence
+    libX11
+    libXcomposite
+    libXext
+    libXrandr
+    libXScrnSaver
+    libXtst
+    libxshmfence
     gnome-keyring
     mesa
     gtk3
