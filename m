From: "plebhash" <plebhash@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liana: add notice to keep version in sync with lianad
Date: Mon, 01 Jul 2024 02:41:07 +0000
Message-ID: <323696.patch.5067b8bc0c25@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696/commits/5067b8bc0c25ab1a92ddb0191ce50fd7b39e463f
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liana/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
index 25f72398ad40..ee5147b7d091 100644
--- a/pkgs/by-name/li/liana/package.nix
+++ b/pkgs/by-name/li/liana/package.nix
@@ -38,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "liana";
-  version = "6.0";
+  version = "6.0"; # keep in sync with lianad
 
   src = fetchFromGitHub {
     owner = "wizardsardine";
