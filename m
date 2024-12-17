From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] genemichaels: 0.5.7 -> 0.5.13
Date: Tue, 17 Dec 2024 19:08:12 +0000
Message-ID: <365966.patch.fbd8e3e405ef@nixpkgs.nixlore.dev>
In-Reply-To: <365966@nixpkgs.nixlore.dev>
References: <365966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365966/commits/fbd8e3e405efcd88dbc43aeda9128dd88d20748b
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps to the latest working version of genemichaels. Includes an update
so that files are not written if they are already formatted correctly.
Removes a failing test that was present from version 0.5.8 to 0.5.12.
---
 pkgs/by-name/ge/genemichaels/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index 557e17934a28..f332cab62f6c 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "genemichaels";
-  version = "0.5.7";
+  version = "0.5.13";
 
   src = fetchFromGitHub {
     owner = "andrewbaxter";
     repo = "genemichaels";
     rev = "genemichaels-v${version}";
-    hash = "sha256-qPyIC9AbRQI+inBft7Dd5R5v+tXtJcZdiV4lBIBwpyM=";
+    hash = "sha256-pzGTKswETm7RR0up1eSWC+X633rsVmEAJ3DYM8z6paQ=";
   };
 
-  cargoHash = "sha256-yPxgYf8N3Dqns/uKhdM++jpzG7zTPhCVVq+7WA9G/SM=";
+  cargoHash = "sha256-FjggpBTzxj9AOJjUq5PmbuE/ImmTMpxN0se9uxRy4KQ=";
 
   cargoBuildFlags = [ "--package ${pname}" ];
 
