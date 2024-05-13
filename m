From: =?utf-8?q?Emre_=C3=87ebi?= <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Forgot to update the previous decleration.
Date: Mon, 13 May 2024 17:05:26 +0000
Message-ID: <311416.patch.141007edfef1@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/141007edfef1298ada7d5404830bc7e5ed89f08c
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index bd91937d6230..54f5038c680c 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -971,7 +971,7 @@ rec {
     /*
   Turkish
   */
-  tr_TR = tr_tr;
+  tr_TR = tr-tr;
   tr-tr = mkDict rec {
     pname = "hunspell-dict-tr-tr";
     version = "1.1.1";
