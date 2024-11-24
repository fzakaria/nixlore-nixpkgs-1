From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Update pkgs/by-name/di/distant/package.nix
Date: Sun, 24 Nov 2024 03:32:52 +0000
Message-ID: <358612.patch.7a8594b9e0cb@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/7a8594b9e0cb452bf3bae1435f96625f440c9bd6
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/di/distant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
index efff59ace324..ea566eb2f346 100644
--- a/pkgs/by-name/di/distant/package.nix
+++ b/pkgs/by-name/di/distant/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "chipsenkbeil";
-    repo = pname;
+    repo = "distant";
     rev = "v${version}";
     hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
   };
