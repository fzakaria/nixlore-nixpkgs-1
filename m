From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-risczero: 0.17.0 -> 1.1.1
Date: Sun, 29 Sep 2024 06:34:12 +0000
Message-ID: <345235.patch.212027c54517@nixpkgs.nixlore.dev>
In-Reply-To: <345235@nixpkgs.nixlore.dev>
References: <345235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345235/commits/212027c545172ca024f55473d6025a8dc7353e88
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-risczero/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-risczero/default.nix b/pkgs/development/tools/rust/cargo-risczero/default.nix
index ead0103d3f65..c7f4274381cc 100644
--- a/pkgs/development/tools/rust/cargo-risczero/default.nix
+++ b/pkgs/development/tools/rust/cargo-risczero/default.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-risczero";
-  version = "0.17.0";
+  version = "1.1.1";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-UXCZ4l45zcyn2AnfDW6dNdEnXCWL2waNwDTbermgS6M=";
+    hash = "sha256-mFzQxDCUYpdZKsXHsBBxKDbOLnabDmLcPFs/lLtoiV8=";
   };
 
-  cargoHash = "sha256-KkV+ZQAPegbeZKj3ixDSFQEyKwkKeMYceSc27xGtQms=";
+  cargoHash = "sha256-2OJRyiJD5ZjdoqAGkFEkArsylXZwoS5qOGhiPE1VjMw=";
 
   nativeBuildInputs = [
     pkg-config
