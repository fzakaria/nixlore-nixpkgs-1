From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Update pkgs/tools/misc/cp-p/default.nix
Date: Tue, 21 Nov 2023 17:30:30 +0000
Message-ID: <269005.patch.b0039356196c@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/b0039356196cde86d047f67cfc17c222c3e25e67
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Henri Menke <henri@henrimenke.de>
---
 pkgs/tools/misc/cp-p/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
index 67c2141819bb..5e059b91a33f 100644
--- a/pkgs/tools/misc/cp-p/default.nix
+++ b/pkgs/tools/misc/cp-p/default.nix
@@ -3,8 +3,8 @@
 , fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  name = "cp-p";
   pname = "cp-p";
+  version = "unstable-2022-08-07";
 
   src = fetchFromGitHub {
     owner = "Naheel-Azawy";
