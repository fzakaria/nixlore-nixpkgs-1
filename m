From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lemurs: remove with lib;
Date: Fri, 21 Feb 2025 21:41:16 +0000
Message-ID: <384051.patch.6cce0b973d89@nixpkgs.nixlore.dev>
In-Reply-To: <384051@nixpkgs.nixlore.dev>
References: <384051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384051/commits/6cce0b973d890e282c99b478cf061459cabb54f3
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemurs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index cf0924b96561..0d5095feaa64 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -34,14 +34,14 @@ rustPlatform.buildRustPackage {
     version = "0.3.2";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Customizable TUI display/login manager written in Rust";
     homepage = "https://github.com/coastalwhite/lemurs";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       jeremiahs
       nullcube
     ];
