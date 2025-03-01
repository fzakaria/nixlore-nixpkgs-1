From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keylight-cli: fix build
Date: Sat, 01 Mar 2025 08:08:02 +0000
Message-ID: <386006.patch.78107ec6baec@nixpkgs.nixlore.dev>
In-Reply-To: <386006@nixpkgs.nixlore.dev>
References: <386006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386006/commits/78107ec6baec8e6c738876fd96d31d487d206ed4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keylight-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix
index 8814788e73df..bf0e43e5c74a 100644
--- a/pkgs/by-name/ke/keylight-cli/package.nix
+++ b/pkgs/by-name/ke/keylight-cli/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "versality";
     repo = "keylight-cli";
     tag = "v${version}";
-    sha256 = "sha256-gzTvMBa7JVckxLnltlR5XOj6BBbfPXZei7Wj3f1n4Kw=";
+    hash = "sha256-boL6Sg+C9OxMEcr5tAFCn8NxCDrJ6I2nMn9/2yMOYRI=";
   };
 
   buildInputs = [ babashka ];
