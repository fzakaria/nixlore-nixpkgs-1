From: =?utf-8?q?Emre_=C3=87ebi?= <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update dictionaries.nix, adding the reccomended change 1
Date: Mon, 13 May 2024 17:05:24 +0000
Message-ID: <311416.patch.7efcec954cd0@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/7efcec954cd0df08f03becb92926f38eda72e556
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/development/libraries/hunspell/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 33307fba81af..ba608a9beda7 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -972,7 +972,7 @@ rec {
   Turkish
   */
   tr_TR = tr_tr;
-  tr_tr = mkDict rec {
+  tr-tr = mkDict rec {
     pname = "hunspell-dict-tr-tr";
     version = "1.1.1";
 
