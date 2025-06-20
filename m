From: "Fang Deng" <fang@elfang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] rime-wanxiang: update version to v8.1.4
Date: Fri, 20 Jun 2025 02:28:43 +0000
Message-ID: <418310.patch.0ce35f84006a@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310/commits/0ce35f84006a22ceb071f33b9367d32667ac2d19
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from v8.0.0 rime-wanxiang and rime-wanxiang-pro have been merged into a
single repository.
---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index 42d4d3a6b862..60e05f137110 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-wanxiang";
-  version = "7.1.1";
+  version = "8.1.4";
 
   src = fetchFromGitHub {
     owner = "amzxyz";
