From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocsipersist-lib: 1.1.0 -> 2.0.0
Date: Wed, 12 Jun 2024 02:01:17 +0000
Message-ID: <319196.patch.f59d7fe305d9@nixpkgs.nixlore.dev>
In-Reply-To: <319196@nixpkgs.nixlore.dev>
References: <319196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319196/commits/f59d7fe305d9c49991e5a2de6a57afc0fea9bbfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocsipersist/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsipersist/lib.nix b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
index e21c1979cc23..11e2b94c4f46 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/lib.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "ocsipersist-lib";
-  version = "1.1.0";
+  version = "2.0.0";
 
   duneVersion = "3";
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
     owner = "ocsigen";
     repo = "ocsipersist";
     rev = version;
-    sha256 = "sha256:1d6kdcfjvrz0dl764mnyxc477aa57rvmzkg154qc915w2y1nbz9a";
+    sha256 = "sha256-bSxlcnbEBar88yLoUTKAue7iz/EuJfbcyFGeDFitnSs=";
   };
 
   buildInputs = [ lwt_ppx ];
