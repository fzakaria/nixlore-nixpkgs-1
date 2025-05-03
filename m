From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autodock-vina: pin boost
Date: Sat, 03 May 2025 19:59:21 +0000
Message-ID: <403997.patch.ab21c6905738@nixpkgs.nixlore.dev>
In-Reply-To: <403997@nixpkgs.nixlore.dev>
References: <403997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403997/commits/ab21c69057389efaab48968c661b02b6a66a8aa1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/autodock-vina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/chemistry/autodock-vina/default.nix b/pkgs/applications/science/chemistry/autodock-vina/default.nix
index a084459cc1d7..9225c94c9419 100644
--- a/pkgs/applications/science/chemistry/autodock-vina/default.nix
+++ b/pkgs/applications/science/chemistry/autodock-vina/default.nix
@@ -2,11 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  boost,
+  boost186,
   glibc,
 }:
 let
-  boost' = boost.override {
+  boost' = boost186.override {
     enableShared = false;
   };
 in
