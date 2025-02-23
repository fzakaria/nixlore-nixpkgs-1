From: "GNUqb114514" <110373832+GNUqb114514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix zsh-abbr license issue
Date: Sun, 23 Feb 2025 11:24:14 +0000
Message-ID: <384492.patch.97b82147234d@nixpkgs.nixlore.dev>
In-Reply-To: <384492@nixpkgs.nixlore.dev>
References: <384492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384492/commits/97b82147234d06edf5ae586a47ec50eab0ac1a48
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-abbr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-abbr/package.nix b/pkgs/by-name/zs/zsh-abbr/package.nix
index 3bdbbb59166e..b7290c2addaa 100644
--- a/pkgs/by-name/zs/zsh-abbr/package.nix
+++ b/pkgs/by-name/zs/zsh-abbr/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/olets/zsh-abbr";
     description = "Zsh manager for auto-expanding abbreviations, inspired by fish shell";
-    license = with licenses; [cc-by-nc-nd-40 hl3];
+    license = with licenses; [cc-by-nc-sa-40 hl3];
     maintainers = with maintainers; [icy-thought];
     platforms = platforms.all;
   };
