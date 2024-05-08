From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ocamlPackages.mad: 0.5.2 -> 0.5.3
Date: Wed, 08 May 2024 13:39:27 +0000
Message-ID: <310112.patch.b0661e6cf000@nixpkgs.nixlore.dev>
In-Reply-To: <310112@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112/commits/b0661e6cf000c62fd1f3cf0a77f25c50903fb158
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/savonet/ocaml-mad/compare/v0.5.2...v0.5.3
---
 pkgs/development/ocaml-modules/mad/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
index 79e2fd035f5a..096987f737f8 100644
--- a/pkgs/development/ocaml-modules/mad/default.nix
+++ b/pkgs/development/ocaml-modules/mad/default.nix
@@ -2,13 +2,15 @@
 
 buildDunePackage rec {
   pname = "mad";
-  version = "0.5.2";
+  version = "0.5.3";
+
+  minimalOCamlVersion = "4.06";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-mad";
     rev = "v${version}";
-    sha256 = "sha256-iJjANV2M68v3C3db1n9Y8V6yJKuDBDSjtMteamndN7U=";
+    sha256 = "sha256-rSFzWyUYTrGL7GvVsY5qKdCXqY/XJQkuBerexG838jc=";
   };
 
   buildInputs = [ dune-configurator ];
