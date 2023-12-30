From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] yourkit-java: use a more precise name
Date: Sat, 30 Dec 2023 23:21:43 +0000
Message-ID: <277811.patch.1755fd1be113@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/1755fd1be1138aa0933b310af58091fd4a31badb
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yourkit-java/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yourkit-java/update.sh b/pkgs/by-name/yo/yourkit-java/update.sh
index 062569b6e683..0b95732f6b74 100755
--- a/pkgs/by-name/yo/yourkit-java/update.sh
+++ b/pkgs/by-name/yo/yourkit-java/update.sh
@@ -25,7 +25,7 @@ function calc_hash () {
     nix-prefetch --option extra-experimental-features flakes \
                  "{ stdenv, fetchzip }:
 stdenv.mkDerivation {
-  pname = \"yourkit-java-source\";
+  pname = \"yourkit-java-binary\";
   version = \"$version\";
   src = fetchzip {
     url = \"$url\";
