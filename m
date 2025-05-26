From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rwalk: 0.9.0 -> 0.10.4-dev
Date: Mon, 26 May 2025 06:27:11 +0000
Message-ID: <411026.patch.301027fd0fb9@nixpkgs.nixlore.dev>
In-Reply-To: <411026@nixpkgs.nixlore.dev>
References: <411026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411026/commits/301027fd0fb9d33c232577b219490838fefeada1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rw/rwalk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
index 144a6b8356fa..d1b117529018 100644
--- a/pkgs/by-name/rw/rwalk/package.nix
+++ b/pkgs/by-name/rw/rwalk/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rwalk";
-  version = "0.9.0";
+  version = "0.10.4-dev";
 
   src = fetchFromGitHub {
     owner = "cestef";
     repo = "rwalk";
     tag = "v${version}";
-    hash = "sha256-W42b3fUezMpOPaNmTogUbgn67nCiKteCkkYUAux9Ng4=";
+    hash = "sha256-u+mD4L+Vyram1xiaE0Pimj6ZrgME5WRb7sFAQ80zaAk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-9zZLHjDpnxL3aR8zX4eNU1mpMDzMqzMC+Wr+DWVimUo=";
+  cargoHash = "sha256-ghdkGJDLdS0331y3yY0vbW59CHaPDGO/YTKZLr5zYn8=";
 
   nativeBuildInputs = [
     pkg-config
