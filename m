From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rwalk: 0.9.0 -> 0.10.5-dev
Date: Fri, 06 Jun 2025 04:07:11 +0000
Message-ID: <414417.patch.c9ed602856bb@nixpkgs.nixlore.dev>
In-Reply-To: <414417@nixpkgs.nixlore.dev>
References: <414417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414417/commits/c9ed602856bb35f962e0ac6332038d4118c18e48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rw/rwalk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
index 144a6b8356fa..d82121f5e15d 100644
--- a/pkgs/by-name/rw/rwalk/package.nix
+++ b/pkgs/by-name/rw/rwalk/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rwalk";
-  version = "0.9.0";
+  version = "0.10.5-dev";
 
   src = fetchFromGitHub {
     owner = "cestef";
     repo = "rwalk";
     tag = "v${version}";
-    hash = "sha256-W42b3fUezMpOPaNmTogUbgn67nCiKteCkkYUAux9Ng4=";
+    hash = "sha256-43Z8dc2bl4pZkUpfRgYjZhlzaPM50bBTZOInd37Be0w=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-9zZLHjDpnxL3aR8zX4eNU1mpMDzMqzMC+Wr+DWVimUo=";
+  cargoHash = "sha256-jxk2nybPD3WTGWDv3DHv0W63MrTcvIz8bxpCwp9R9Zk=";
 
   nativeBuildInputs = [
     pkg-config
