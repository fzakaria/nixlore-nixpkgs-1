From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hyphenDicts: fix typo
Date: Sun, 07 Jul 2024 15:47:00 +0000
Message-ID: <325290.patch.f06856ecfcdb@nixpkgs.nixlore.dev>
In-Reply-To: <325290@nixpkgs.nixlore.dev>
References: <325290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325290/commits/f06856ecfcdb149c968d0c0fcb72c2b344b45356
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hyphen/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 2273c8056c8f..39569441bdec 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -50,7 +50,7 @@ rec {
     pname = "hyphen-dict-en-us";
     src =  hyphen.src;
     meta = {
-      inherit (hyphen.meta) homepage platforms license mainatiners;
+      inherit (hyphen.meta) homepage platforms license maintainers;
       description = "Hyphen dictionary for English (United States)";
     };
     installPhase = ''
