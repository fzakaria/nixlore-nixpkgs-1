From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update CONTRIBUTING.md (fix typo)
Date: Sat, 09 Mar 2024 00:24:42 +0000
Message-ID: <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383/commits/e3c0fdbc34f5399af3d1ca3011f46b6bf2f8e48f
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 6ac7f24bfb59..d0f91d3dccf4 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -743,7 +743,7 @@ Names of files and directories should be in lowercase, with dashes between words
 
 #### Use of `with`
 
-`with` is a somewhat controversial feature of nix syntax, it can reduce repition, but easily can make code unreadable or buggy if used carelessly.
+`with` is a somewhat controversial feature of nix syntax, it can reduce repetition, but easily can make code unreadable or buggy if used carelessly.
 
 recommended uses:
 - `meta.maintainers = with lib.maintainers; [ ... ]`
