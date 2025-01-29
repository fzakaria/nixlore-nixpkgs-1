From: "Mia" <59005594+kawaiiepic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/wv/wvkbd/package.nix
Date: Wed, 29 Jan 2025 19:06:32 +0000
Message-ID: <377795.patch.2b5878b18f0e@nixpkgs.nixlore.dev>
In-Reply-To: <377795@nixpkgs.nixlore.dev>
References: <377795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377795/commits/2b5878b18f0e7d31eb5853cd9d5db838fc537966
X-GitHub-Login: kawaiiepic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/wv/wvkbd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index 7454d8f2f2bc..f646cbf08bb0 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "jjsullivan5196";
-    repo = pname;
+    repo = "wvkbd";
     tag = "v${version}";
     hash = "sha256-8KRJsx0Zv1VH/lR/QEE9kkzEY2qWihHaog2YxgNd4Rs=";
   };
