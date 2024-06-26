From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] xcb-util-xrm: correct license
Date: Wed, 26 Jun 2024 00:28:13 +0000
Message-ID: <322521.patch.b858833da3df@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/b858833da3df49fba27c43a31bf1061e8b9af4b7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                       | 5 +++++
 pkgs/servers/x11/xorg/xcb-util-xrm.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 61d4ca9d9ee8..893d2bd81ff9 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1259,6 +1259,11 @@ in mkLicense lset) ({
     fullName = "X11 License";
   };
 
+  x11DistributeModifications = {
+    spdxId = "X11-distribute-modifications-variant";
+    fullName = "X11 License Distribution Modification Variant";
+  };
+
   xfig = {
     spdxId = "Xfig";
     fullName = "xfig";
diff --git a/pkgs/servers/x11/xorg/xcb-util-xrm.nix b/pkgs/servers/x11/xorg/xcb-util-xrm.nix
index 0235ad29cc6e..9b2bd190c265 100644
--- a/pkgs/servers/x11/xorg/xcb-util-xrm.nix
+++ b/pkgs/servers/x11/xorg/xcb-util-xrm.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "XCB utility functions for the X resource manager";
     homepage = "https://github.com/Airblader/xcb-util-xrm";
-    license = licenses.mit; # X11 variant
+    license = licenses.x11DistributeModifications;
     platforms = with platforms; unix;
   };
 }
