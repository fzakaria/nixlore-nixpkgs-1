From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] coordgenlibs: enable tests
Date: Sat, 30 Dec 2023 04:40:31 +0000
Message-ID: <277651.patch.1881026b3d5e@nixpkgs.nixlore.dev>
In-Reply-To: <277651@nixpkgs.nixlore.dev>
References: <277651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277651/commits/1881026b3d5e4979fc3b791ec905701b7ab95629
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/coordgenlibs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/coordgenlibs/default.nix b/pkgs/development/libraries/coordgenlibs/default.nix
index 36cfc5e03762..1a457535ad05 100644
--- a/pkgs/development/libraries/coordgenlibs/default.nix
+++ b/pkgs/development/libraries/coordgenlibs/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE = "-Wno-unused-but-set-variable";
   };
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Schrodinger-developed 2D Coordinate Generation";
     maintainers = [ maintainers.rmcgibbo ];
