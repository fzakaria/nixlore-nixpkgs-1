From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update CONTRIBUTING.md
Date: Sat, 09 Mar 2024 00:24:41 +0000
Message-ID: <294383.patch.0e45fe72b7a7@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383/commits/0e45fe72b7a701399ad4776909a22ef9ca23f216
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 3d8c7ee1f3e5..6ac7f24bfb59 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -757,6 +757,6 @@ unacceptable uses:
 - `with lib;` anywhere outside of `meta`
 - nested `with` anywhere outside of `meta`
 - `with` at the top of a file
-- `with` at the start of an expression that spans
+- `with` at the start of a longer expression that might not fit onto a single screen.
 
 uses of `with` other than those listed here are left up to the discretion of PR reviewers.
