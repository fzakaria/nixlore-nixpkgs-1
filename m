From: "summersamara" <summersamara@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Fix indent style issue: use spaces not tabs
Date: Sun, 14 Jul 2024 18:27:49 +0000
Message-ID: <327172.patch.7caf0ad318a0@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/7caf0ad318a0005a4885d6fb8ee4e3edf0aac4e0
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index 34474f73f128..eda76f08c3ed 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     hash = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";
   };
   postPatch = ''
-  	# Fix compiler error that wants a string literal as format string for `wprintw`
+    # Fix compiler error that wants a string literal as format string for `wprintw`
     substituteInPlace sel_file.c \
       --replace-fail 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
   '';
