From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mitra: 3.9.0 -> 3.11.0
Date: Mon, 09 Dec 2024 00:53:31 +0000
Message-ID: <363426.patch.782085a4ad36@nixpkgs.nixlore.dev>
In-Reply-To: <363426@nixpkgs.nixlore.dev>
References: <363426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363426/commits/782085a4ad360daf04ef81e8ef52480807c947b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index b27b13490a04..a634c0ac8788 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -6,20 +6,20 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mitra";
-  version = "3.9.0";
+  version = "3.11.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "silverpill";
     repo = "mitra";
     rev = "v${version}";
-    hash = "sha256-reBG9h3jI4ONxYIwM2QdXlTC8ohmSrPm18sLOeI/2wY=";
+    hash = "sha256-sxHp7br0fYIif17TZFDZpogiiI3WavFgqF+++QNpIfE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-WoJzFhxBDHuUNGaNsqieev93hg0Eo604tAM0HZJv9tA=";
+  cargoHash = "sha256-LEqrR5+20up23/lqSj5Ruqch5tnKEhAeMBQZ+nSDeZM=";
 
-  # MEMO: mitra v3.9.0 tests failed with cargo option, "--offline"
+  # MEMO: mitra v3.11.0 tests failed with cargo option, "--offline"
   doCheck = false;
 
   RUSTFLAGS = [
