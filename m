From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ipinfo: enable structuredAttrs
Date: Sat, 12 Dec 2026 00:25:09 +0000
Message-ID: <601100.patch.a707d442969b@nixpkgs.nixlore.dev>
In-Reply-To: <601100@nixpkgs.nixlore.dev>
References: <601100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601100/commits/a707d442969b21122fbec4c87b729e3ec41f6598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipinfo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index 366108f405de..4077a2a77826 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = null;
+  __structuredAttrs = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
