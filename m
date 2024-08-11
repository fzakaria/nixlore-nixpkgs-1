From: "EdenEast" <edenofest@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxmux: change tuxmux version to correct format
Date: Sun, 11 Aug 2024 20:23:52 +0000
Message-ID: <333981.patch.62c9c0e2a0a2@nixpkgs.nixlore.dev>
In-Reply-To: <333981@nixpkgs.nixlore.dev>
References: <333981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333981/commits/62c9c0e2a0a2c70c55b42bb582e3cb5d9e5ddbab
X-GitHub-Login: EdenEast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxmux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxmux/package.nix b/pkgs/by-name/tu/tuxmux/package.nix
index 2195113333bd..9ec0400e41d2 100644
--- a/pkgs/by-name/tu/tuxmux/package.nix
+++ b/pkgs/by-name/tu/tuxmux/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "edeneast";
     repo = pname;
-    rev = "tuxmux-v${version}";
+    rev = "v${version}";
     hash = "sha256-WtcEPvNC1GLOfX0ULUnGHtVO8CyHWQYAPCKwsUlKEzc=";
   };
 
