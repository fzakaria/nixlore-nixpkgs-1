From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/packages/build-support: remove stray backtick
Date: Tue, 31 Dec 2024 19:40:43 +0000
Message-ID: <369755.patch.a46eb8266a24@nixpkgs.nixlore.dev>
In-Reply-To: <369755@nixpkgs.nixlore.dev>
References: <369755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369755/commits/a46eb8266a241677a2b11be343be4cdd7236c52a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects a start/end error in the formatting of code in one of the
examples.
---
 doc/packages/build-support.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index cf6a13384753..80392f4d121e 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -98,5 +98,5 @@ substituteAllFiles {
 }
 ```
 
-in the resulting derivation, every instance of `@hello@` will be replaced with `there` in `$out/foo.txt` and` `$out/bar.txt`; `baz.txt` will not be processed nor will it appear in `$out`.
+in the resulting derivation, every instance of `@hello@` will be replaced with `there` in `$out/foo.txt` and `$out/bar.txt`; `baz.txt` will not be processed nor will it appear in `$out`.
 :::
