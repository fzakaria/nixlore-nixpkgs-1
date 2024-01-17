From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: add 'bin' output
Date: Wed, 17 Jan 2024 12:57:40 +0000
Message-ID: <281542.patch.205b37dc67bc@nixpkgs.nixlore.dev>
In-Reply-To: <281542@nixpkgs.nixlore.dev>
References: <281542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281542/commits/205b37dc67bc0e4353cb69c7b0353d79b71fc57d
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libjxl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 820f466d8447..f228669a0858 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   pname = "libjxl";
   version = "0.8.2";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "bin" "dev" ];
 
   src = fetchFromGitHub {
     owner = "libjxl";
