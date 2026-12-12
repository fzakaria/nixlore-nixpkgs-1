From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minissdpd: 1.6.0 -> 1.6.1
Date: Sat, 12 Dec 2026 12:48:03 +0000
Message-ID: <601325.patch.2307c9ad1dc9@nixpkgs.nixlore.dev>
In-Reply-To: <601325@nixpkgs.nixlore.dev>
References: <601325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601325/commits/2307c9ad1dc92940f5bb6d90b361dfa77624c839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minissdpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minissdpd/package.nix b/pkgs/by-name/mi/minissdpd/package.nix
index f356a6ebe867..909f72d137fe 100644
--- a/pkgs/by-name/mi/minissdpd/package.nix
+++ b/pkgs/by-name/mi/minissdpd/package.nix
@@ -7,10 +7,10 @@
 
 stdenv.mkDerivation rec {
   pname = "minissdpd";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
-    sha256 = "sha256-9MLepqRy4KXMncotxMH8NrpVOOrPjXk4JSkyUXJVRr0=";
+    sha256 = "sha256-ogQRtZsEnRtcKI9Mf06cTM53/pTOJ/rDmhIimlLBPb0=";
     url = "http://miniupnp.free.fr/files/download.php?file=${pname}-${version}.tar.gz";
     name = "${pname}-${version}.tar.gz";
   };
