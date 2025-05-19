From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headphones-toolbox: 0.0.7 -> 0.0.6
Date: Mon, 19 May 2025 01:11:13 +0000
Message-ID: <408566.patch.dc1d2f45644b@nixpkgs.nixlore.dev>
In-Reply-To: <408566@nixpkgs.nixlore.dev>
References: <408566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408566/commits/dc1d2f45644b246d84a6b1fe560be8652ec69a7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headphones-toolbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index d5e6b9565523..2da0f5fcf874 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "headphones-toolbox";
-  version = "0.0.7";
+  version = "0.0.6";
   tag = "test-tauri-v2-2";
 
   src = fetchFromGitHub {
