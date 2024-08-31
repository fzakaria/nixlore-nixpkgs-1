From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] vulkan-volk: 1.3.283.0 -> 1.3.290.0
Date: Sat, 31 Aug 2024 10:52:06 +0000
Message-ID: <338599.patch.2314a5687b0a@nixpkgs.nixlore.dev>
In-Reply-To: <338599@nixpkgs.nixlore.dev>
References: <338599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338599/commits/2314a5687b0a165dad261e465f20d36a3f30786a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zeux/volk/compare/vulkan-sdk-1.3.283.0...vulkan-sdk-1.3.290.0
---
 pkgs/by-name/vu/vulkan-volk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
index d65002027a17..378e32cd01a2 100644
--- a/pkgs/by-name/vu/vulkan-volk/package.nix
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "volk";
-  version = "1.3.283.0";
+  version = "1.3.290.0";
 
   src = fetchFromGitHub {
     owner = "zeux";
     repo = "volk";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-AoUStYeSTu6YmdyKgx0n3O+p3asb39GU6HSHgOhhFhQ=";
+    hash = "sha256-SbTBwS4mJETrXRT7QMJX9F8ukcZmzz8+1atVbB/fid4=";
   };
 
   nativeBuildInputs = [ cmake ];
