From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cloudfoundry-cli: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:06 +0000
Message-ID: <601020.patch.d4b12abaf566@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/d4b12abaf5666b17bc13fefb45b6054e3d520965
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudfoundry-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
index 510873ebfe43..193eff6e237a 100644
--- a/pkgs/by-name/cl/cloudfoundry-cli/package.nix
+++ b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
@@ -21,6 +21,7 @@ buildGoModule (finalAttrs: {
     sha256 = "sha256-ovGOHIXfSK9BmJiNAhJXn0ulnG7rVjNdhyeeeneMcH0=";
   };
   vendorHash = "sha256-bVGOhjXxwHS1uNKCA1cJ/jL5mwpF3tDzvf/KYuXICqA=";
+  __structuredAttrs = true;
 
   subPackages = [ "." ];
 
