From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2024-05-19 -> 0-unstable-2024-08-19
Date: Wed, 21 Aug 2024 16:55:51 +0000
Message-ID: <336359.patch.b68f05daa5e0@nixpkgs.nixlore.dev>
In-Reply-To: <336359@nixpkgs.nixlore.dev>
References: <336359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336359/commits/b68f05daa5e0a09e1bd555ca9fa5ff93d27d9a94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index 887ec14ff0f4..62bae2c162ca 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2024-05-19";
+  version = "0-unstable-2024-08-19";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "7be6974b6d81c116bba39f6707dc640f6636fa4e";
-    hash = "sha256-jsrnAFE99d0U0LdddTL7G1p416qJfSNR935TZFH3Swk=";
+    rev = "fa6563cf7b40f3bfbf09e856420bff8de6820558";
+    hash = "sha256-jv5TZSp36UGbaRiXv9iUNLu3DE/yrWANQhY6TWLPD8c=";
   };
 
   propagatedBuildInputs = [ lua ];
