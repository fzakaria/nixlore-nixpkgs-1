From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: fix license
Date: Tue, 02 Apr 2024 00:17:24 +0000
Message-ID: <300817.patch.31de231f8212@nixpkgs.nixlore.dev>
In-Reply-To: <300817@nixpkgs.nixlore.dev>
References: <300817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300817/commits/31de231f82126685c820010a9015d63d920dceb5
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KiCad has been under the GPL (not AGPL) since 6.0.0.

https://github.com/KiCad/kicad-source-mirror/commit/4ef02fd699ee6b2b03dfdfdf4e7297b09051e801
https://www.kicad.org/about/licenses/
---
 pkgs/applications/science/electronics/kicad/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index d884a60c984f..209d47875f8d 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation rec {
       Just the build products, the libraries are passed via an env var in the wrapper, default.nix
     '';
     homepage = "https://www.kicad.org/";
-    license = lib.licenses.agpl3Plus;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
 }
