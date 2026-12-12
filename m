From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gobuster: enable structuredAttrs
Date: Sat, 12 Dec 2026 00:25:08 +0000
Message-ID: <601100.patch.a2e09dd5e0a9@nixpkgs.nixlore.dev>
In-Reply-To: <601100@nixpkgs.nixlore.dev>
References: <601100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601100/commits/a2e09dd5e0a90d418ebd8115c43b1672a3f42d28
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobuster/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gobuster/package.nix b/pkgs/by-name/go/gobuster/package.nix
index 0588ab19d823..fb9c066460d5 100644
--- a/pkgs/by-name/go/gobuster/package.nix
+++ b/pkgs/by-name/go/gobuster/package.nix
@@ -18,6 +18,7 @@ buildGoModule rec {
   __darwinAllowLocalNetworking = true;
 
   vendorHash = "sha256-rTN8omPTfSVfp/ythGWxVyq6rR7tJCN2znwMGixiw90=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
