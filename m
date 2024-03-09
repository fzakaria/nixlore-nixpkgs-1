From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] CONTRIBUTING.md: fix typo
Date: Sat, 09 Mar 2024 00:24:40 +0000
Message-ID: <294383.patch.8b27943ac814@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383/commits/8b27943ac8148be2783bc6de070bc15af2b4ab92
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index f9bfe81bdbd4..3d8c7ee1f3e5 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -753,7 +753,7 @@ acceptable uses:
 - `meta = with lib; { ... }`
   this allows you to not have to write `lib` twice for `licenses` and `maintainers`, at the cost of nesting `with`.
 
-unaccaptable uses:
+unacceptable uses:
 - `with lib;` anywhere outside of `meta`
 - nested `with` anywhere outside of `meta`
 - `with` at the top of a file
