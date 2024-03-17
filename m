From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update package.nix
Date: Sun, 17 Mar 2024 12:45:04 +0000
Message-ID: <296636.patch.d0e491fb5273@nixpkgs.nixlore.dev>
In-Reply-To: <296636@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636/commits/d0e491fb5273659f0d3b09dd49697f1d75fcf635
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jussi Kuokkanen <44469719+Lurkki14@users.noreply.github.com>
---
 pkgs/by-name/vi/vidmerger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index 2d6cb7262043..2ec2bd135f4c 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -14,6 +14,7 @@ rustPlatform.buildRustPackage rec {
     rev = version;
     hash = "sha256-TnVDbhMPBByuhXNuKiyhq6wD3XZgp8nGtIf+7XkVmw8=";
   };
+  
   cargoLock = {
     lockFile = ./Cargo.lock;
   };
