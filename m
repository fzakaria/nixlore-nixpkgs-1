From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-memory-allocator: 3.2.0 -> 3.2.1
Date: Tue, 18 Feb 2025 01:03:18 +0000
Message-ID: <382984.patch.8ce1edbdf26e@nixpkgs.nixlore.dev>
In-Reply-To: <382984@nixpkgs.nixlore.dev>
References: <382984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382984/commits/8ce1edbdf26e0756d4d1bf14875e7ad9987326db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-memory-allocator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
index f7c34918daa3..728187a2aadc 100644
--- a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
+++ b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vulkan-memory-allocator";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "GPUOpen-LibrariesAndSDKs";
     repo = "VulkanMemoryAllocator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f9TmMUbWqS00Ib3gpPQpd/0D02nDBUgYvPJ8rSFizFY=";
+    hash = "sha256-PnrzYZfTZU02odvmUrD9he1T6O09vhfOfhkvgEBnDHk=";
   };
 
   # A compiler is only required for the samples. This lets us use stdenvNoCC.
