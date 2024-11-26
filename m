From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spacevim: change maintainer
Date: Tue, 26 Nov 2024 14:38:00 +0000
Message-ID: <359304.patch.e93754bc37d9@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304/commits/e93754bc37d928567e48ab9a2e47b2cd1974cd4a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacevim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spacevim/package.nix b/pkgs/by-name/sp/spacevim/package.nix
index 66e5686b5df1..82268cc69616 100644
--- a/pkgs/by-name/sp/spacevim/package.nix
+++ b/pkgs/by-name/sp/spacevim/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://spacevim.org/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.fzakaria ];
+    maintainers = [ lib.maintainers.perchun ];
     platforms = lib.platforms.all;
     mainProgram = "spacevim";
   };
