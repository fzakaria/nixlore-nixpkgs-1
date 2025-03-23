From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update all-packages.nix
Date: Sun, 23 Mar 2025 23:41:00 +0000
Message-ID: <392554.patch.44aa59632995@nixpkgs.nixlore.dev>
In-Reply-To: <392554@nixpkgs.nixlore.dev>
References: <392554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392554/commits/44aa59632995d4a42468b9883c32bd57ec06a1a3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix eval error
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc26ed0420c1..f60f0d0cf9db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -947,7 +947,7 @@ with pkgs;
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
 
-  afsctool = callPackage ../tools/filesystems/afsctool { };
+  afsctool = callPackage ../by-name/af/afsctool/package.nix { };
 
   aioblescan = with python3Packages; toPythonApplication aioblescan;
 
