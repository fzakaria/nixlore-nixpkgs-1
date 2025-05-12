From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-upstream: 1.5.0 -> 1.6.0
Date: Mon, 12 May 2025 21:46:45 +0000
Message-ID: <406582.patch.12daec4f2d72@nixpkgs.nixlore.dev>
In-Reply-To: <406582@nixpkgs.nixlore.dev>
References: <406582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406582/commits/12daec4f2d721845ee6aecf81b3700393909540d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-upstream/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-upstream/package.nix b/pkgs/by-name/gi/git-upstream/package.nix
index bc93518ddff1..ddadd1a61a3a 100644
--- a/pkgs/by-name/gi/git-upstream/package.nix
+++ b/pkgs/by-name/gi/git-upstream/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "git-upstream";
-  version = "1.5.0";
+  version = "1.6.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -15,11 +15,11 @@ rustPlatform.buildRustPackage {
     owner = "9999years";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-ooqz2Xp/nljx2+zQsc/RjVbGG/5YTeggU6pB8lGK0o8=";
+    hash = "sha256-rdxpo1OZD/fpBm76zD7U/YeZOBpliKXJN87LJkw6A28=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-oIrUjb+yJgDR5GYrG3hPLpXYJynR9eeX00emcrcjmZY=";
+  cargoHash = "sha256-7h0aWb7xJjDJedQp9xXc+deW0hM+qBJcG36Sd8fo+Fg=";
 
   meta = {
     homepage = "https://github.com/9999years/git-upstream";
