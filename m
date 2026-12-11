From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] egctl: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:10 +0000
Message-ID: <601020.patch.d3964ede5aa0@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/d3964ede5aa0cc117cef0d178c26ad3b123eeb7c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203910.JfUFCGdp-FlTVw2PCFWMyQIMHlDUqbDqCbQg8mDx0nk@z>

---
 pkgs/by-name/eg/egctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
index 5356a99e2961..ec91f520ecaf 100644
--- a/pkgs/by-name/eg/egctl/package.nix
+++ b/pkgs/by-name/eg/egctl/package.nix
@@ -19,6 +19,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-0yP72zcHkbWOCqK82R0St5it522wPzWD/lBh1QDQ9T4=";
+  __structuredAttrs = true;
   # Fix case-insensitive conflicts producing platform-dependent checksums
   # https://github.com/microsoft/go-mssqldb/issues/234
   proxyVendor = true;
