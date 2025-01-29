From: "Mia" <59005594+kawaiiepic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sha256 to hash
Date: Wed, 29 Jan 2025 19:06:31 +0000
Message-ID: <377795.patch.84621776ba25@nixpkgs.nixlore.dev>
In-Reply-To: <377795@nixpkgs.nixlore.dev>
References: <377795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377795/commits/84621776ba250726bc5f67d7a6eba83c0ae65b83
X-GitHub-Login: kawaiiepic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/wv/wvkbd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index d66c62856383..7454d8f2f2bc 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "jjsullivan5196";
     repo = pname;
     tag = "v${version}";
-    sha256 = "sha256-8KRJsx0Zv1VH/lR/QEE9kkzEY2qWihHaog2YxgNd4Rs=";
+    hash = "sha256-8KRJsx0Zv1VH/lR/QEE9kkzEY2qWihHaog2YxgNd4Rs=";
   };
 
   postPatch = ''
