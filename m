From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikken: 0.8.2 -> 0.8.3-develop
Date: Mon, 30 Jun 2025 22:24:40 +0000
Message-ID: <421355.patch.5d5576946328@nixpkgs.nixlore.dev>
In-Reply-To: <421355@nixpkgs.nixlore.dev>
References: <421355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421355/commits/5d557694632838793c9d331900f08b526e4aa653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jikken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
index 414fdbf372a0..bcb8d00cdd29 100644
--- a/pkgs/by-name/ji/jikken/package.nix
+++ b/pkgs/by-name/ji/jikken/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jikken";
-  version = "0.8.2";
+  version = "0.8.3-develop";
 
   src = fetchFromGitHub {
     owner = "jikkenio";
     repo = "jikken";
     rev = "v${version}";
-    hash = "sha256-8A9b9Ms/unv+qQRd5jiTV/6SJa6ZYLsE0fK97ohacPI=";
+    hash = "sha256-A3z7PfP0OpPbY0UJnqYDpRhh/wY1tM7wmI4Y6FRDSa4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-nwFTKol5phXFuDzAcnPoFq8UrrqMDE6NuitpXE5qJwU=";
+  cargoHash = "sha256-XT2jmBuDySjYZJKU4vloghOsCa2kTfjPHX73VGHYSto=";
 
   nativeBuildInputs = [ pkg-config ];
 
