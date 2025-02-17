From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jsonschema-cli: remove leading indefinite article in description
Date: Mon, 17 Feb 2025 08:25:00 +0000
Message-ID: <382774.patch.27750eefe295@nixpkgs.nixlore.dev>
In-Reply-To: <382774@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774/commits/27750eefe295d066c032120c2f6096c8837aa979
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/f47ba1d9e9218f3b8571331a297ae343bc07339f/pkgs/README.md?plain=1#L406

Co-authored-by: Tert0 <tert0byte@gmail.com>
---
 pkgs/by-name/js/jsonschema-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 5ab7d62dc14a..8e98663fe44a 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = {
-    description = "A fast command-line tool for JSON Schema validation";
+    description = "Fast command-line tool for JSON Schema validation";
     homepage = "https://github.com/Stranger6667/jsonschema";
     changelog = "https://github.com/Stranger6667/jsonschema/releases/tag/rust-v${version}";
     license = lib.licenses.mit;
