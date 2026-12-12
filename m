From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] go-import-lint: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:34:56 +0000
Message-ID: <601269.patch.386e405916a2@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269/commits/386e405916a2b5325abaa24671c22257aa364749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-import-lint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-import-lint/package.nix b/pkgs/by-name/go/go-import-lint/package.nix
index 37d2e6e4b7a0..2b85bac79409 100644
--- a/pkgs/by-name/go/go-import-lint/package.nix
+++ b/pkgs/by-name/go/go-import-lint/package.nix
@@ -15,6 +15,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-YaIKtbdjqtmHGZgk3AlHrSJrWGMGJTIv1t/LYoB4vmw=";
   };
   vendorHash = null;
+  __structuredAttrs = true;
 
   passthru.updateScript = nix-update-script { };
 
