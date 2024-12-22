From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim: set maintainers to lib.teams.neovim
Date: Sun, 22 Dec 2024 21:39:33 +0000
Message-ID: <367471.patch.14fc3db57d44@nixpkgs.nixlore.dev>
In-Reply-To: <367471@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471/commits/14fc3db57d4453770ee6142e95484fffa1bed91c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index f1e4db150b0d..b8d3e76cd16c 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -265,10 +265,7 @@ stdenv.mkDerivation (
         asl20
         vim
       ];
-      maintainers = with lib.maintainers; [
-        manveru
-        rvolosatovs
-      ];
+      maintainers = lib.teams.neovim.members;
       platforms = lib.platforms.unix;
     };
   }
