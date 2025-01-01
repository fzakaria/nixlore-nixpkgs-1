From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] littlefs-fuse: remove emery as maintainer
Date: Wed, 01 Jan 2025 23:24:22 +0000
Message-ID: <370068.patch.7edc4f645f66@nixpkgs.nixlore.dev>
In-Reply-To: <370068@nixpkgs.nixlore.dev>
References: <370068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370068/commits/7edc4f645f660ef5a6d7371a4ee2eac09385beae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not want to maintain projects that don't provide an easily
accessible and understandable history of changes.
---
 pkgs/by-name/li/littlefs-fuse/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/littlefs-fuse/package.nix b/pkgs/by-name/li/littlefs-fuse/package.nix
index 8b6570466bfb..3bbaefc31cb9 100644
--- a/pkgs/by-name/li/littlefs-fuse/package.nix
+++ b/pkgs/by-name/li/littlefs-fuse/package.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
   meta = src.meta // {
     description = "FUSE wrapper that puts the littlefs in user-space";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "littlefs-fuse";
     inherit (fuse.meta) platforms;
     # fatal error: 'linux/fs.h' file not found
