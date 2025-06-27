From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swim: 0.13.0 -> 0.14.0
Date: Fri, 27 Jun 2025 02:11:59 +0000
Message-ID: <420405.patch.850371491820@nixpkgs.nixlore.dev>
In-Reply-To: <420405@nixpkgs.nixlore.dev>
References: <420405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420405/commits/8503714918202285e6d53a63634e6c5ffef8f39e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/spade-lang/swim/-/compare/v0.13.0...v0.14.0

Changelog: https://gitlab.com/spade-lang/swim/-/blob/v0.14.0/CHANGELOG.md
---
 pkgs/by-name/sw/swim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 448d972eaa9d..1011b0f4e9dd 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swim";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "swim";
     rev = "v${version}";
-    hash = "sha256-0H45kOIwFMdp+eIQJNutLUC/jEpWKsPfEZXDUOUa12g=";
+    hash = "sha256-M0L+DJZHtp5iV23OysPSgcjt4uMW0TeUA9cXcz4tJB0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-fF+43tZzr6lxVovMCIaDwf9JKweqiMMR+BNojIqQREY=";
+  cargoHash = "sha256-u1glW7Gvw86PbqZAXwgACQpdw6EKOJSyaWgOnNX/voY=";
 
   preConfigure = ''
     # de-vendor spade git submodule
