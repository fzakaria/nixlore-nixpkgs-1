From: "Pedro Mendes" <pedrohrmendes@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iwe: 0.0.30 -> 0.0.31
Date: Sun, 06 Apr 2025 18:08:44 +0000
Message-ID: <396614.patch.e7069a528bc5@nixpkgs.nixlore.dev>
In-Reply-To: <396614@nixpkgs.nixlore.dev>
References: <396614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396614/commits/e7069a528bc5bde256286a8d9f05b568dfdc9886
X-GitHub-Login: phrmendes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index bffacfd5d887..f676a8c64b2b 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
-  version = "0.0.30";
+  version = "0.0.31";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
     tag = "iwe-v${finalAttrs.version}";
-    hash = "sha256-KIhBzPFEPayihDPGy9Zlb59Nf5oOiySKCIS0OClqZnU=";
+    hash = "sha256-5+5PdLxqVz2K6gqTqjBcQO6EKvHy/Mvx3v8MbpZbDSU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-mADJKDRTixToyol9KEtYWsOy/P70itLAtjh3UbqUz9E=";
+  cargoHash = "sha256-MtS/1imbhsPwLKKxjIju2dsk3RuykujcQYe2PDk4CcI=";
 
   cargoBuildFlags = [
     "--package=iwe"
