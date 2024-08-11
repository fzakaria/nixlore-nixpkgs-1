From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: dev-2025-01 -> dev-2025-04
Date: Sun, 11 Aug 2024 21:55:42 +0000
Message-ID: <333993.patch.5d7321ee41dd@nixpkgs.nixlore.dev>
In-Reply-To: <333993@nixpkgs.nixlore.dev>
References: <333993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333993/commits/5d7321ee41dd7eba36b67b1c4afbfeda03ec586c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 8b8ce9205098..962b81f8d8a3 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -15,7 +15,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "odin";
-  version = "dev-2025-01";
+  version = "dev-2025-04";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
