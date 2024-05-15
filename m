From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] 0.4.1 -> 0.4.2
Date: Wed, 15 May 2024 08:22:05 +0000
Message-ID: <311879.patch.aea65624d77a@nixpkgs.nixlore.dev>
In-Reply-To: <311879@nixpkgs.nixlore.dev>
References: <311879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311879/commits/aea65624d77a3e61851453fd4d147d6af54b63d0
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/fo/fooyin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index e39f3a7db272..5edf7bc7b566 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "ludouzi";
