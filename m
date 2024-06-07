From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig: 0.12 -> 0.13
Date: Fri, 07 Jun 2024 00:00:01 +0000
Message-ID: <317861.patch.f51fda9caba6@nixpkgs.nixlore.dev>
In-Reply-To: <317861@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861/commits/f51fda9caba6192c87d67bcb774bc93e17e23f79
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b5ad183e6af..217171e3b156 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25042,7 +25042,7 @@ with pkgs;
   zig_0_13 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.13 {
     llvmPackages = llvmPackages_18;
   };
-  zig = zig_0_12;
+  zig = zig_0_13;
 
   zimlib = callPackage ../development/libraries/zimlib { };
 
