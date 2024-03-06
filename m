From: "Erik" <erikvillarreal7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] add missing ";"
Date: Wed, 06 Mar 2024 22:42:23 +0000
Message-ID: <293885.patch.9df7c9833d37@nixpkgs.nixlore.dev>
In-Reply-To: <293885@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885/commits/9df7c9833d37d7f599e3d3997cf4c105c0c4f1b7
X-GitHub-Login: LynxEko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosqlbooster4mongo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
index 9e7a7fb7da44..932b480aa2c6 100644
--- a/pkgs/by-name/no/nosqlbooster4mongo/package.nix
+++ b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
@@ -8,7 +8,7 @@
 }:
 let
   pname = "nosqlbooster4mongo";
-  major_version = "10"
+  major_version = "10";
   version = "${major_version}.0.3";
   src = fetchurl {
     url = "https://s3.nosqlbooster.com/download/releasesv${major_version}/nosqlbooster4mongo-${version}.AppImage";
