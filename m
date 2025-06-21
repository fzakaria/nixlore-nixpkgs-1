From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikken: 0.8.2 -> 0.8.3-develop
Date: Sat, 21 Jun 2025 12:22:43 +0000
Message-ID: <418726.patch.a6aaaa33dc3e@nixpkgs.nixlore.dev>
In-Reply-To: <418726@nixpkgs.nixlore.dev>
References: <418726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418726/commits/a6aaaa33dc3e3f000670c5a0ed2469b825e8c4e9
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
 
