From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] Delete trailing whitespace
Date: Wed, 03 Jan 2024 21:07:10 +0000
Message-ID: <278570.patch.6b40a327c844@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/6b40a327c8444f8917188970915bf2fe9c26ba46
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1bdc290f3da..fbeaf195b516 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38225,7 +38225,7 @@ with pkgs;
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
   rogauracore = callPackage ../tools/misc/rogauracore { };
-  
+
   rott = callPackage ../games/rott { SDL = SDL_compat; };
 
   rott-shareware = rott.override {
