From: "ardishco" <ardishco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrpc: changed version number to 3.4.0
Date: Wed, 01 May 2024 12:48:30 +0000
Message-ID: <308269.patch.07e46497a719@nixpkgs.nixlore.dev>
In-Reply-To: <308269@nixpkgs.nixlore.dev>
References: <308269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308269/commits/07e46497a719a8b2167eb74340dc638788f07071
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
index 423def8d169f..137cd7cde283 100644
--- a/pkgs/by-name/ar/arrpc/package.nix
+++ b/pkgs/by-name/ar/arrpc/package.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 }: buildNpmPackage rec {
   pname = "arrpc";
-  version = "3.3.1";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "OpenAsar";
