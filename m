From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cryptoscan: enable structuredAttrs
Date: Sat, 12 Dec 2026 00:25:07 +0000
Message-ID: <601100.patch.b309979551c4@nixpkgs.nixlore.dev>
In-Reply-To: <601100@nixpkgs.nixlore.dev>
References: <601100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601100/commits/b309979551c46c0e550748de188357b57d399b76
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptoscan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cryptoscan/package.nix b/pkgs/by-name/cr/cryptoscan/package.nix
index 5e998862a908..e30fef778b48 100644
--- a/pkgs/by-name/cr/cryptoscan/package.nix
+++ b/pkgs/by-name/cr/cryptoscan/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
