From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] aks-mcp-server: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:02 +0000
Message-ID: <601020.patch.d0fc98767af0@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/d0fc98767af027dc64bca7c828602409a2283446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203902.eL6kctd-VLv37LDo_9GUv5U1cKZcmM2laTAsQl70WHA@z>

---
 pkgs/by-name/ak/aks-mcp-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
index 6e9bbf3904dc..7a62c553a20e 100644
--- a/pkgs/by-name/ak/aks-mcp-server/package.nix
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -21,6 +21,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-EdDiLibw3OXtTmAaD6PIi6xiW7+x8TUeAezdjpu8IjY=";
+  __structuredAttrs = true;
 
   subPackages = [ "cmd/aks-mcp" ];
 
