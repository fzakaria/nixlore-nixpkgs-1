From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] authz0: enable structuredAttrs
Date: Sat, 12 Dec 2026 00:25:06 +0000
Message-ID: <601100.patch.d1619ce228f4@nixpkgs.nixlore.dev>
In-Reply-To: <601100@nixpkgs.nixlore.dev>
References: <601100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601100/commits/d1619ce228f4a635c1cb678a4f84f6ecdb4950f3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authz0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/authz0/package.nix b/pkgs/by-name/au/authz0/package.nix
index 0234a5bedb1f..1443dba4f9f9 100644
--- a/pkgs/by-name/au/authz0/package.nix
+++ b/pkgs/by-name/au/authz0/package.nix
@@ -16,6 +16,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-ARPrArvCgxLdCaiUdJyjB/9GbbldnMXwFbyYubbsqxc=";
+  __structuredAttrs = true;
 
   meta = {
     description = "Automated authorization test tool";
