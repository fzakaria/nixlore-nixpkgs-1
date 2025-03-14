From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uuidm: 0.9.9 -> 0.9.10
Date: Fri, 14 Mar 2025 04:34:27 +0000
Message-ID: <389727.patch.8d2d29b719a8@nixpkgs.nixlore.dev>
In-Reply-To: <389727@nixpkgs.nixlore.dev>
References: <389727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389727/commits/8d2d29b719a830754debbceb31478f7ecaf34de4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uuidm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
index 7c389f87f651..77ca17170585 100644
--- a/pkgs/development/ocaml-modules/uuidm/default.nix
+++ b/pkgs/development/ocaml-modules/uuidm/default.nix
@@ -7,7 +7,7 @@
   ocamlbuild,
   topkg,
   cmdliner,
-  version ? if lib.versionAtLeast ocaml.version "4.14" then "0.9.9" else "0.9.8",
+  version ? if lib.versionAtLeast ocaml.version "4.14" then "0.9.10" else "0.9.8",
 }:
 
 lib.throwIfNot (lib.versionAtLeast ocaml.version "4.08")
@@ -21,7 +21,7 @@ lib.throwIfNot (lib.versionAtLeast ocaml.version "4.08")
       url = "https://erratique.ch/software/uuidm/releases/uuidm-${version}.tbz";
       hash =
         {
-          "0.9.9" = "sha256-jOgNF05dpoU/XQEefSZhn3zSlQ1BA1b/U4Ib9j2mvFo=";
+          "0.9.10" = "sha256-kWVZSofWMyky5nAuxoh1xNhwMKZ2qUahL3Dh27J36Vc=";
           "0.9.8" = "sha256-/GZbkJVDQu1UY8SliK282kUWAVMfOnpQadUlRT/tJrM=";
         }
         ."${version}";
