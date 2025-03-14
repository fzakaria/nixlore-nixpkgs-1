From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zitadel: Add benaryorg as Co-maintainer
Date: Fri, 14 Mar 2025 05:53:08 +0000
Message-ID: <389737.patch.d8ec5abd54b2@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737/commits/d8ec5abd54b22c90d1d458c56afc0ffa328375ec
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/zi/zitadel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 13c962edb20c..eefe435c2b7c 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -202,6 +202,7 @@ buildGoModule rec {
     maintainers = builtins.attrValues {
       inherit (lib.maintainers)
         nrabulinski
+        benaryorg
         ;
     };
   };
