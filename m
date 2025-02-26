From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl-client: 0.8.3 -> 0.8.4
Date: Wed, 26 Feb 2025 15:50:08 +0000
Message-ID: <385280.patch.3a94e0abf28b@nixpkgs.nixlore.dev>
In-Reply-To: <385280@nixpkgs.nixlore.dev>
References: <385280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385280/commits/3a94e0abf28b39c5040d62d35d43f62271487b7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index ba37d4b3e19e..2a6cbdce116d 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "trdl-client";
-  version = "0.8.3";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
     rev = "v${version}";
-    hash = "sha256-7qhtn64nIcZLThXYLhrs/b5Z6k2mghJ77w6SyVcHmX4=";
+    hash = "sha256-dMBQb7ePvgGrPliDZ1R5KNWD+FHQQu/guaQNVKKWygM=";
   };
 
   sourceRoot = "${src.name}/client";
