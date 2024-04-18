From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] chore: remove debug
Date: Thu, 18 Apr 2024 10:40:10 +0000
Message-ID: <305026.patch.f87f4afc5c53@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/f87f4afc5c53e94fe1f7b54e66c2b4ddf12bf051
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiwitalk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index 4ba18b7f1ded..b170c5cd169e 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation rec {
   ];
 
   preBuild = ''
-    echo "DEBUG: ${pnpm-deps}"
     export HOME=$(mktemp -d)
     pnpm config set package-manager-strict false
     pnpm config set store-dir ${pnpm-deps}
