From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] incorporate the suggestion at https://github.com/NixOS/nixpkgs/pull/277534/files#r1450959283
Date: Fri, 29 Dec 2023 12:55:47 +0000
Message-ID: <277534.patch.7aa84efba260@nixpkgs.nixlore.dev>
In-Reply-To: <277534@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534/commits/7aa84efba2600d1c2446c2dee95cf8d36ba437bc
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/trivial-build-helpers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index a33d499ceb15..315d0c68d257 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -226,7 +226,7 @@ Writes a text file within a subdirectory of the store.
 
 : the contents of the file.
 
-The store path will be a directory. The Nix store identifier will be generated based on various elements of the path.
+The store path will be a directory.
 
 ::: {.example #ex-writeTextDir}
 # Usage of `writeTextDir`
