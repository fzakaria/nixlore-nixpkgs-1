From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-ce: 8.3.17 -> 8.3.18
Date: Sat, 12 Dec 2026 14:31:48 +0000
Message-ID: <601376.patch.cfe1804daa8b@nixpkgs.nixlore.dev>
In-Reply-To: <601376@nixpkgs.nixlore.dev>
References: <601376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601376/commits/cfe1804daa8bb694e6999ed07df6ca5bc2ff0259
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-ce/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index 1d05bbb223fb..e24e2902e05d 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mongodb-ce";
-  version = "8.3.17";
+  version = "8.3.18";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -59,15 +59,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-INMCcoPwhWmslQQrQ9PLUqwcOwkuWvByc6t8iTeK+Po=";
+        hash = "sha256-daWFsVEPE7UloN3pw2FcY5vArYuSIrQNqBx6xhfwdrM=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-aarch64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-jvmJIFzHiXfwRdPcAiELBJlxJa8++twfCGP8pt5I9qo=";
+        hash = "sha256-4WTyxmjyCEChc/Ilvmq56zJWcd1jnPJUle7rs7kzeY8=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://fastdl.mongodb.org/osx/mongodb-macos-arm64-${finalAttrs.version}.tgz";
-        hash = "sha256-DXqabs9Jh+LHqBls3bMCuRDLMlqbmiVRADB63HW8K6c=";
+        hash = "sha256-jfNGeH6wJkFXYIdkqVGQqotgyng4T/0NFGCvuCfprmA=";
       };
     };
     updateScript =
