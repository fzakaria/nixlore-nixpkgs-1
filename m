From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] fluxcd-operator-mcp: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:12 +0000
Message-ID: <601020.patch.af208c596318@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/af208c596318d76a44d8bef5756364a0fc8eba9d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203912.wo9Uj1p4rK6jirfQNksc1HKCdSItI5eathbQ8R-Ix1w@z>

---
 pkgs/by-name/fl/fluxcd-operator-mcp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
index e5584d24e38a..c8885762976e 100644
--- a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
@@ -19,6 +19,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-9iDxoWnizmTQ4FqxjlGPQO8Au2FxIdcgggtP+3dTOaU=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
