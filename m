From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblc3: 1.1.1 -> 1.1.2
Date: Sat, 01 Feb 2025 00:53:00 +0000
Message-ID: <378388.patch.a86be4fb58b7@nixpkgs.nixlore.dev>
In-Reply-To: <378388@nixpkgs.nixlore.dev>
References: <378388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378388/commits/a86be4fb58b7a15b32fc2b125258c07a04e0a5dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblc3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblc3/package.nix b/pkgs/by-name/li/liblc3/package.nix
index 0da8995a793f..8ab037e596bb 100644
--- a/pkgs/by-name/li/liblc3/package.nix
+++ b/pkgs/by-name/li/liblc3/package.nix
@@ -8,7 +8,7 @@
 
 let
   name = "liblc3";
-  version = "1.1.1";
+  version = "1.1.2";
 in
 stdenv.mkDerivation {
   pname = name;
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "google";
     repo = "liblc3";
     rev = "v${version}";
-    sha256 = "sha256-h9qy04FqlHXp0bOUoP4+WqI0yrM78e56S+DEn3HztYo=";
+    sha256 = "sha256-OWuj68+YztIh/dPvwqjW7ch7Ph3aiEIDvO9rMkVIrQ8=";
   };
 
   outputs = [
