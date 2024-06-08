From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brickstore: 0-unstable-2024-05-02 -> 2024.5.2
Date: Sat, 08 Jun 2024 14:34:55 +0000
Message-ID: <318291.patch.a7449ea31818@nixpkgs.nixlore.dev>
In-Reply-To: <318291@nixpkgs.nixlore.dev>
References: <318291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318291/commits/a7449ea31818f9e0a19a0fde564c33ab25eaa2ac
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do have proper releases, no reason to tag the unstable.
---
 pkgs/by-name/br/brickstore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
index 03d3dd06c6c5..0f53cf2c790e 100644
--- a/pkgs/by-name/br/brickstore/package.nix
+++ b/pkgs/by-name/br/brickstore/package.nix
@@ -16,12 +16,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "brickstore";
-  version = "0-unstable-2024-05-02";
+  version = "2024.5.2";
 
   src = fetchFromGitHub {
     owner = "rgriebl";
     repo = "brickstore";
-    rev = "v2024.5.2";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Bu9oNbZm3lx/CfYAReHyWe/kW+kaefDWeBtWLHOCORU=";
     fetchSubmodules = true;
   };
