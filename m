From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/libraries/hunspell/dictionaries.nix
Date: Mon, 13 May 2024 17:05:27 +0000
Message-ID: <311416.patch.d98d705974e1@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/d98d705974e178bd53aa2d5ffc7fc23ee7414bf6
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 54f5038c680c..7bdc1980e672 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -968,9 +968,7 @@ rec {
     };
   };
 
-    /*
-  Turkish
-  */
+  /* Turkish */
   tr_TR = tr-tr;
   tr-tr = mkDict rec {
     pname = "hunspell-dict-tr-tr";
