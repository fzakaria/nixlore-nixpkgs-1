From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] kube-router: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:15 +0000
Message-ID: <601020.patch.b98531e63fd3@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/b98531e63fd3a7bee6a1adbecb4ed9ddd1d4583a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203915.NU0cSPf9Jonm5e0CfqrcaFVOT1IxJ4BRuLwlnGfjD-w@z>

---
 pkgs/by-name/ku/kube-router/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ku/kube-router/package.nix b/pkgs/by-name/ku/kube-router/package.nix
index 1031e3a04f8a..43517e6702bf 100644
--- a/pkgs/by-name/ku/kube-router/package.nix
+++ b/pkgs/by-name/ku/kube-router/package.nix
@@ -18,6 +18,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-XdCqwOfOUAjiNeNNto/x2KqjfdW/mjzSIiHNAdLfFiw=";
+  __structuredAttrs = true;
 
   env.CGO_ENABLED = 0;
 
