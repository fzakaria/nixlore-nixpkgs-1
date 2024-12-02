From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-web: unpin unsupported nix version
Date: Mon, 02 Dec 2024 14:31:59 +0000
Message-ID: <361108.patch.2b096722f537@nixpkgs.nixlore.dev>
In-Reply-To: <361108@nixpkgs.nixlore.dev>
References: <361108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361108/commits/2b096722f537249fbfe8476dfd4b3955781d5ce9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 513229662d382e2111ec16aaecd0a70aed2f28ad)
---
 pkgs/by-name/ni/nix-web/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
index 21d6c9f15d0c..d6bff84c75a6 100644
--- a/pkgs/by-name/ni/nix-web/package.nix
+++ b/pkgs/by-name/ni/nix-web/package.nix
@@ -5,7 +5,7 @@
 , pkg-config
 , openssl
 , nixVersions
-, nixPackage ? nixVersions.nix_2_18
+, nixPackage ? nixVersions.stable
 , darwin
 }:
 
