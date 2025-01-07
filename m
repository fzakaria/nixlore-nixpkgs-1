From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update pkgs/by-name/ai/airwin2rack/package.nix
Date: Tue, 07 Jan 2025 11:34:32 +0000
Message-ID: <371759.patch.dba1752c6b07@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/dba1752c6b07e7ac2022addc7b7794731de98571
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index e706199633df..2b8579b933f8 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -51,7 +51,7 @@ let
     fetchSubmodules = true;
   };
 
-  vcvRackSdk = srcOnly pkgs.vcv-rack;
+  vcvRackSdk = srcOnly vcv-rack;
   pname = "airwin2rack";
   version = "2.13.0";
 in
