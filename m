From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/fetchers: correct fetchtorrent sha256 attribute to hash
Date: Thu, 04 Jul 2024 10:45:03 +0000
Message-ID: <324531.patch.2969ce1dd3d4@nixpkgs.nixlore.dev>
In-Reply-To: <324531@nixpkgs.nixlore.dev>
References: <324531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324531/commits/2969ce1dd3d4ec4bb5cf5f1ccb826862a958bef2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems incorrect because sha256 is not an acceptable attribute of
fetchtorrent.
---
 doc/build-helpers/fetchers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 0cc271f5db8c..2167df3f1748 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -869,7 +869,7 @@ It produces packages that cannot be built automatically.
 fetchtorrent {
   config = { peer-limit-global = 100; };
   url = "magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c";
-  sha256 = "";
+  hash = "";
 }
 ```
 
