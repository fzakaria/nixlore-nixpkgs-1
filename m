From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustus: 1.0.0 -> 1.1.1
Date: Mon, 17 Feb 2025 21:20:58 +0000
Message-ID: <382941.patch.4d0fbe969635@nixpkgs.nixlore.dev>
In-Reply-To: <382941@nixpkgs.nixlore.dev>
References: <382941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382941/commits/4d0fbe96963535a98822edc7be4f238fdd0a047f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index 131adc26f6fa..7145f03f3d11 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -11,20 +11,20 @@
 
 let
   pname = "rustus";
-  version = "1.0.0";
+  version = "1.1.1";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
 
   src = fetchFromGitHub {
     owner = "s3rius";
-    repo = pname;
-    rev = "a7ebbc3f4c367b0c71b49972b1f6ebbeb08634b8";
-    hash = "sha256-S3hq6G78HRQVLJuuwfC6U7NQXMSdllrC/ZolVPZRTsA=";
+    repo = "rustus";
+    tag = version;
+    hash = "sha256-TEZGZWaO86BxmgK3bNTstSAKhXnDk9zTKL3RZz457A8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-PxXv9El81z6r1KJAMaF+pzB74tY3e2dxXzPPKakSeZ0=";
+  cargoHash = "sha256-qK8c/iEy7R544cMfBY2NMDAHq6RaJIS/mp9Ij6fO3Tg=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
