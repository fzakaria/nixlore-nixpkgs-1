From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lighthouse: remove unused ganache dependency
Date: Tue, 03 Dec 2024 01:03:59 +0000
Message-ID: <361285.patch.61491604ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <361285@nixpkgs.nixlore.dev>
References: <361285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361285/commits/61491604ed7fe202cee6ae6f0c79caaeed22ad14
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/lighthouse/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
index 2afce895da6e..3846ae0a82a1 100644
--- a/pkgs/applications/blockchains/lighthouse/default.nix
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -5,7 +5,6 @@
 , lib
 , lighthouse
 , nix-update-script
-, nodePackages
 , openssl
 , pkg-config
 , postgresql
@@ -131,7 +130,6 @@ rustPlatform.buildRustPackage rec {
   ];
 
   nativeCheckInputs = [
-    nodePackages.ganache
     postgresql
   ];
 
