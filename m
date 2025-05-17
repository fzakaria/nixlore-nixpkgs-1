From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tdigest: 2.2.0 -> 2.2.1
Date: Sat, 17 May 2025 22:55:37 +0000
Message-ID: <408184.patch.ff6fc870da9d@nixpkgs.nixlore.dev>
In-Reply-To: <408184@nixpkgs.nixlore.dev>
References: <408184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408184/commits/ff6fc870da9daa16943b2fe7fba73accea49eb52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tdigest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
index 5ea7ed0f7ee0..b414744f617b 100644
--- a/pkgs/development/ocaml-modules/tdigest/default.nix
+++ b/pkgs/development/ocaml-modules/tdigest/default.nix
@@ -9,16 +9,16 @@
 
 buildDunePackage rec {
   pname = "tdigest";
-  version = "2.2.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "SGrondin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Z2rOaiNGvVDbRwf5XfoNIcenQdrE3fxHnfzyi6Ki2Ic=";
+    sha256 = "sha256-faJ8ZQ7AWDHWfyQ2jq6+8TMe4G4NLjqHxYzLzt2LGh4=";
   };
 
-  minimalOCamlVersion = "4.14";
+  minimalOCamlVersion = "5.1";
 
   # base v0.17 compatibility
   patches = [ ./tdigest.patch ];
