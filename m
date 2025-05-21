From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lwd: 0.3 -> 0.4
Date: Wed, 21 May 2025 15:12:23 +0000
Message-ID: <409452.patch.23a4bcc44725@nixpkgs.nixlore.dev>
In-Reply-To: <409452@nixpkgs.nixlore.dev>
References: <409452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409452/commits/23a4bcc447259c88eee923abf39a73d08a441c4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwd/default.nix b/pkgs/development/ocaml-modules/lwd/default.nix
index b83541271dd7..e68b98407345 100644
--- a/pkgs/development/ocaml-modules/lwd/default.nix
+++ b/pkgs/development/ocaml-modules/lwd/default.nix
@@ -7,14 +7,14 @@
 
 buildDunePackage rec {
   pname = "lwd";
-  version = "0.3";
+  version = "0.4";
 
   minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/let-def/lwd/releases/download/v${version}/lwd-${version}.tbz";
-    sha256 = "sha256-H/vyW2tn2OBuWwcmPs8NcINXgFe93MSxRd8dzeoXARI=";
+    sha256 = "sha256-nnFltlBWfPOerF4HuVNGzXcZxRSdsM+abeD5ZdQ+x8U=";
   };
 
   propagatedBuildInputs = [ seq ];
