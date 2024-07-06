From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-loader: 1.3.283.0 -> 1.3.289
Date: Sat, 06 Jul 2024 13:09:16 +0000
Message-ID: <325038.patch.dff774502bf8@nixpkgs.nixlore.dev>
In-Reply-To: <325038@nixpkgs.nixlore.dev>
References: <325038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325038/commits/dff774502bf84e302845d01d3ec7e4cefc5cac2b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vulkan-loader/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 97e513107825..96db1346e6f9 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-loader";
-  version = "1.3.283.0";
+  version = "1.3.289";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Loader";
-    rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-pe4WYbfB20yRI5Pg+RxgmQcmdXsSoRxbBkQ3DdAL8r4=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-V69wo/eJnWSqdtwfzw6nq3THEZYABDIIIJ5tRhpeHxM=";
   };
 
   patches = [ ./fix-pkgconfig.patch ];
