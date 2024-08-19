From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status: 2.14 -> 2.15
Date: Mon, 19 Aug 2024 17:13:16 +0000
Message-ID: <335860.patch.db2751a7bbde@nixpkgs.nixlore.dev>
In-Reply-To: <335860@nixpkgs.nixlore.dev>
References: <335860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335860/commits/db2751a7bbde921e2cd4c4447476b31554973de1
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/status.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
index 6c376fab2d4b..9b2bdc31743f 100644
--- a/pkgs/applications/window-managers/i3/status.nix
+++ b/pkgs/applications/window-managers/i3/status.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "i3status";
-  version = "2.14";
+  version = "2.15";
 
   src = fetchurl {
     url = "https://i3wm.org/i3status/i3status-${version}.tar.xz";
-    sha256 = "0929chhvyq9hg4scpcz8r9zn3s9jvbg6a86k3wqa77qg85rh4kaw";
+    sha256 = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
   };
 
   nativeBuildInputs = [ meson ninja perl pkg-config asciidoc xmlto docbook_xml_dtd_45 docbook_xsl ];
