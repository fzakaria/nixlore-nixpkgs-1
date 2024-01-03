From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] Accidentally add package twice
Date: Wed, 03 Jan 2024 21:07:08 +0000
Message-ID: <278570.patch.e0c54f5d8480@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/e0c54f5d84803084cc016907ac1bca3a79213d2a
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6748f5d4f3a5..a1bdc290f3da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38225,9 +38225,7 @@ with pkgs;
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
   rogauracore = callPackage ../tools/misc/rogauracore { };
-
-  rocksndiamonds = callPackage ../games/rocksndiamonds { };
-
+  
   rott = callPackage ../games/rott { SDL = SDL_compat; };
 
   rott-shareware = rott.override {
