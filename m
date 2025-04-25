From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yarn-berry.yarn-berry-fetcher: 1.0.1 -> 1.1.0
Date: Fri, 25 Apr 2025 21:19:03 +0000
Message-ID: <401889.patch.9bebb44711f9@nixpkgs.nixlore.dev>
In-Reply-To: <401889@nixpkgs.nixlore.dev>
References: <401889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401889/commits/9bebb44711f9ff48789d19f1ec9c8fa19609b87c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://cyberchaos.dev/yuka/yarn-berry-fetcher/-/compare/1.0.1...1.1.0

Implemented support for __archiveUrl bindings
---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index aced36b9b700..3f6538fe16c6 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -13,18 +13,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-berry-${toString berryVersion}-fetcher";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     domain = "cyberchaos.dev";
     owner = "yuka";
     repo = "yarn-berry-fetcher";
-    tag = "1.0.1";
-    hash = "sha256-v92+aeGmT151TvcW7FvuooF3g+opdZw7QHY+CcLweJE=";
+    tag = "1.1.0";
+    hash = "sha256-FKnlJZ3VjYXvmmcSb1BKfxBBk0IY0XV+t/ULYJgo/FQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-TR9FT95WAaiRvoYBXeT0U6agF94BAdMswNncYysESKo=";
+  cargoHash = "sha256-0qr95hFYSlY4ZW8AQaTcBtMi7J1CmaoScJ43uDb5MxA=";
 
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;
