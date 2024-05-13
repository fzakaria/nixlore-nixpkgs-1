From: =?utf-8?q?Emre_=C3=87ebi?= <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update dictionaries.nix, adding the reccomended change 2, license declaration
Date: Mon, 13 May 2024 17:05:25 +0000
Message-ID: <311416.patch.55c09928da0f@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/55c09928da0fc3fe81ca8602d23e993475e56a3d
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/development/libraries/hunspell/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index ba608a9beda7..bd91937d6230 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -989,7 +989,7 @@ rec {
     meta = with lib; {
       description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
       homepage = "https://github.com/tdd-ai/hunspell-tr/";
-      license = with licenses; [mpl20];
+      license = licenses.mpl20;
       maintainers = with maintainers; [ samemrecebi ];
       platforms = platforms.all;
     };
