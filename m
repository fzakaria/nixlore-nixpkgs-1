From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] htop-vim: fix meta
Date: Thu, 13 Mar 2025 22:57:51 +0000
Message-ID: <389674.patch.cce88d6e21fc@nixpkgs.nixlore.dev>
In-Reply-To: <389674@nixpkgs.nixlore.dev>
References: <389674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389674/commits/cce88d6e21fcad708b31bb39ac30e2d40040ad1e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htop-vim/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/htop-vim/package.nix b/pkgs/by-name/ht/htop-vim/package.nix
index 55354d827537..cc9d20600ad3 100644
--- a/pkgs/by-name/ht/htop-vim/package.nix
+++ b/pkgs/by-name/ht/htop-vim/package.nix
@@ -72,12 +72,11 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
-    description = "Interactive process viewer";
-    homepage = "https://htop.dev";
+    description = "Interactive process viewer, with vim-style keybindings";
+    homepage = "https://github.com/KoffeinFlummi/htop-vim";
     license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ thiagokokada ];
-    changelog = "https://github.com/htop-dev/htop/blob/${version}/ChangeLog";
     mainProgram = "htop";
   };
 }
