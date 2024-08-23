From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 9.1.0679 -> 9.1.0689
Date: Fri, 23 Aug 2024 05:04:14 +0000
Message-ID: <336692.patch.7a0cc0df321b@nixpkgs.nixlore.dev>
In-Reply-To: <336692@nixpkgs.nixlore.dev>
References: <336692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336692/commits/7a0cc0df321bc4ea4012bae7102fe66c91b800b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GHSA-v2x2-cjcg-f9jm

https://www.openwall.com/lists/oss-security/2024/08/22/3
(cherry picked from commit cc390828efcd16cb1c32899471cafc53c0821662)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 998f7d2271d4..8710f5926f92 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "9.1.0679";
+  version = "9.1.0689";
 
   outputs = [ "out" "xxd" ];
 
@@ -8,7 +8,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-o8GQfHw7KNjDx4zrCfZXyViS9WGiYD3tzS8inq0xqh0=";
+    hash = "sha256-87y/STnGB2Yf64TMwCd6VCFF2kvy+DmNyaXVKPIc86E=";
   };
 
   enableParallelBuilding = true;
