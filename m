From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.7.0
Date: Thu, 22 Aug 2024 05:53:07 +0000
Message-ID: <336473.patch.a4faac2c8f8c@nixpkgs.nixlore.dev>
In-Reply-To: <336473@nixpkgs.nixlore.dev>
References: <336473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336473/commits/a4faac2c8f8c9e60906f2d162b151ae31fbdc0eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 588d25aff2a7..d903bd5227f1 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustic";
-  version = "0.7.0-unstable-2024-08-10";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "rustic-rs";
