From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.wingpanel-applications-menu: 8.0.0 -> 8.0.1
Date: Sat, 01 Mar 2025 00:04:39 +0000
Message-ID: <385942.patch.0f490f14af3c@nixpkgs.nixlore.dev>
In-Reply-To: <385942@nixpkgs.nixlore.dev>
References: <385942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385942/commits/0f490f14af3c70865bb60ad618732a29b2ee147e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/applications-menu/compare/8.0.0...8.0.1
---
 .../wingpanel-indicators/applications-menu/default.nix      | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
index bd93ae6b2565..653ffd35c7a0 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
@@ -13,7 +13,6 @@
 , gtk3
 , json-glib
 , switchboard-with-plugs
-, libsoup_2_4
 , wingpanel
 , zeitgeist
 , bc
@@ -22,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wingpanel-applications-menu";
-  version = "8.0.0";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "applications-menu";
     rev = version;
-    sha256 = "sha256-HA82CcVC2+hJFksOuZ8pFmw7phpkCEjPCgE/5naaPcg=";
+    sha256 = "sha256-bwQI41Znm75GFoXxSbWkY9daAJTMvUo+UHyyPmvzOUA=";
   };
 
   patches = [
@@ -51,7 +50,6 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     libhandy
-    libsoup_2_4
     switchboard-with-plugs
     wingpanel
     zeitgeist
