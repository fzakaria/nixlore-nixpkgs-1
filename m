From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastddsgen: 4.0.2 -> 4.0.3
Date: Thu, 19 Dec 2024 17:17:54 +0000
Message-ID: <366599.patch.bc8b499ff025@nixpkgs.nixlore.dev>
In-Reply-To: <366599@nixpkgs.nixlore.dev>
References: <366599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366599/commits/bc8b499ff025f3542f61dccf1893bf9bd390f335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfc026848f8eaafa855b1ad9748a4bb643e4b8da)
---
 pkgs/by-name/fa/fastddsgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
index 28bc6633f602..8f7e23079ae4 100644
--- a/pkgs/by-name/fa/fastddsgen/package.nix
+++ b/pkgs/by-name/fa/fastddsgen/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "fastddsgen";
-  version = "4.0.2";
+  version = "4.0.3";
 
   gradle = gradle_7;
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     repo = "Fast-DDS-Gen";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-dwShzcS0sCiVZghpjvPYvYu89NNkGWUWPsAzwdzfAqo=";
+    hash = "sha256-jim6Yqo0Gw8oj7AFzI7BEkvS2WZiT1KawbclIFyPpac=";
   };
 
   nativeBuildInputs = [
