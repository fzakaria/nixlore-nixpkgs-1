From: "seksea" <williamireland0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/build-helpers: add missing semicolons
Date: Sun, 24 Mar 2024 13:40:53 +0000
Message-ID: <298632.patch.a4a2399cbdd6@nixpkgs.nixlore.dev>
In-Reply-To: <298632@nixpkgs.nixlore.dev>
References: <298632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298632/commits/a4a2399cbdd6afd81edfc788b60bbf4af8eea345
X-GitHub-Login: seksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/trivial-build-helpers.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 6d14db639938..c9985bda7923 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -488,7 +488,7 @@ writeTextFile {
     echo "hi"
   '';
   executable = true;
-  destination = "bin/my-script"
+  destination = "bin/my-script";
 }
 ```
 
@@ -576,7 +576,7 @@ writeTextFile {
     echo "hi"
   '';
   executable = true;
-  destination = "bin/my-script"
+  destination = "bin/my-script";
 }
 ```
 
