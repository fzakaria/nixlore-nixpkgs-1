From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rotonda: re-enable tests
Date: Sun, 27 Apr 2025 13:53:24 +0000
Message-ID: <402295.patch.8fc1bddb362f@nixpkgs.nixlore.dev>
In-Reply-To: <402295@nixpkgs.nixlore.dev>
References: <402295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402295/commits/8fc1bddb362f8e45a76b4c5ab342d0e6a3bb2f70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rotonda/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ro/rotonda/package.nix b/pkgs/by-name/ro/rotonda/package.nix
index 67143299bdac..436eea306ac8 100644
--- a/pkgs/by-name/ro/rotonda/package.nix
+++ b/pkgs/by-name/ro/rotonda/package.nix
@@ -16,9 +16,6 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-rSIjlLr1mtgyFKRAkcnDKV/MwtYb/ifXewLXhZ4zp7E=";
   };
 
-  doCheck = false;
-  # Test can't be compiled
-
   passthru.updateScript = nix-update-script { };
 
   useFetchCargoVendor = true;
