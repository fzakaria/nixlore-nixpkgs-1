From: "Mathias Zhang" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] libjxl: 0.11.0 -> 0.11.1
Date: Tue, 31 Dec 2024 14:38:10 +0000
Message-ID: <369690.patch.b353d98f9d8f@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690/commits/b353d98f9d8f6b83148303d106b82c2d7763a254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 095b2f82190eb1dd02bc4dbc34f9b9ba301df806)
---
 pkgs/by-name/li/libjxl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 2bd30ddda8e2..21cab31dbcb6 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -27,7 +27,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libjxl";
-  version = "0.11.0";
+  version = "0.11.1";
 
   outputs = [ "out" "dev" ];
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     owner = "libjxl";
     repo = "libjxl";
     rev = "v${version}";
-    hash = "sha256-lBc0zP+f44YadwOU9+I+YYWzTrAg7FSfF3IQuh4LjM4=";
+    hash = "sha256-ORwhKOp5Nog366UkLbuWpjz/6sJhxUO6+SkoJGH+3fE=";
     # There are various submodules in `third_party/`.
     fetchSubmodules = true;
   };
