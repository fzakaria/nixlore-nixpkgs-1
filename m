From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gose: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:34:57 +0000
Message-ID: <601269.patch.13f6e9b807fc@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269/commits/13f6e9b807fc7462da25e17219fb7255d440e10c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index 8c8779b6ea46..e75049184eb5 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -38,6 +38,7 @@ buildGoModule {
   inherit src;
 
   vendorHash = "sha256-GgkHdeZUIaQH0dyVqgoBZ80qpL4zfg7paivOw/2Uw7Y=";
+  __structuredAttrs = true;
 
   env.CGO_ENABLED = 0;
 
