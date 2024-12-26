From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] xfce.xfce4-docklike-plugin: 0.4.2-unstable-2024-11-04 -> 0.4.3
Date: Thu, 26 Dec 2024 14:34:47 +0000
Message-ID: <368351.patch.d5e1bd780c3c@nixpkgs.nixlore.dev>
In-Reply-To: <368351@nixpkgs.nixlore.dev>
References: <368351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368351/commits/d5e1bd780c3c2545b117fdcad680ad1ec315d42b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-docklike-plugin/-/compare/1154bf1c9f291d5699663910d5aac71bb3ab2227...xfce4-docklike-plugin-0.4.3
---
 .../xfce/panel-plugins/xfce4-docklike-plugin/default.nix     | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
index b4f6121033d0..3edcaf239626 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
@@ -14,9 +14,8 @@
 mkXfceDerivation {
   category = "panel-plugins";
   pname = "xfce4-docklike-plugin";
-  version = "0.4.2-unstable-2024-11-04";
-  rev = "1154bf1c9f291d5699663910d5aac71bb3ab2227";
-  sha256 = "sha256-uno3qNyuesK/hJMdAxHZS6XMysr7ySOgJ5ACXGcIWFs=";
+  version = "0.4.3";
+  sha256 = "sha256-cQ9B/sIzp1sq3GXPMtbb8xrfFhWiBS+FDe7/qlWVPdA=";
 
   buildInputs = [
     cairo
