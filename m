From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-hdr-layer-kwin6: 0-unstable-2025-02-13 -> 0-unstable-2025-03-07
Date: Wed, 12 Mar 2025 22:05:51 +0000
Message-ID: <389370.patch.6ff158ab8618@nixpkgs.nixlore.dev>
In-Reply-To: <389370@nixpkgs.nixlore.dev>
References: <389370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389370/commits/6ff158ab8618af5d203679b0b86f95ae7ce0a6e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
index 342b81c2314a..1a493297c6bb 100644
--- a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
+++ b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-hdr-layer-kwin6";
-  version = "0-unstable-2025-02-13";
+  version = "0-unstable-2025-03-07";
 
   depsBuildBuild = [ pkg-config ];
 
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Zamundaaa";
     repo = "VK_hdr_layer";
-    rev = "1f13469feb0704bcf56b64fd6ec3793e5087d895";
-    hash = "sha256-5WfkIATcwecr+ioI4GfQQ34G0jWLctZ4oBlSFqw6UE8=";
+    rev = "7c0553d88b38e62eb7fd83f3d25f50733309c866";
+    hash = "sha256-arJJWel6WooZ4SHwl0NXK44xOMgHMo1n++eJSVrone4=";
     fetchSubmodules = true;
   };
 
