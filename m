From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] describing the composiion of the store path elements is not really that useful
Date: Fri, 29 Dec 2023 12:55:49 +0000
Message-ID: <277534.patch.39227d5ce39c@nixpkgs.nixlore.dev>
In-Reply-To: <277534@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534/commits/39227d5ce39c9004972ca3b15e89268ceaeca7db
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/trivial-build-helpers.chapter.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 1da9e3b4c955..c8c141cc83e5 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -186,7 +186,7 @@ a string.
 
 : will be the contents of the file.
 
-The store path will include the the name, and it will be a file. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.
+The store path will include the the name, and it will be a file.
 
 Here is an example.
 
@@ -267,7 +267,7 @@ Writes a script within the store.
 
 The created file is marked as executable.
 
-The store path will include the the name, and it will be a file. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.
+The store path will include the the name, and it will be a file.
 
 Here is an example.
 
@@ -312,7 +312,7 @@ The created file is marked as executable.
 
 The file's contents will be put into `/nix/store/<store path>/bin/<name>`.
 
-The store path will include the the name, and it will be a directory. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.
+The store path will include the the name, and it will be a directory.
 
 ::: {.example #ex-writeScriptBin}
 # Usage of `writeScriptBin`
@@ -355,7 +355,7 @@ The created file is marked as executable.
 
 This function is almost exactly like `writeScript`, but it prepends a shebang line that points to the runtime shell (usually bash) at the top of the file contents.
 
-The store path will include the the name, and it will be a file. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.
+The store path will include the the name, and it will be a file.
 
 Here is an example.
 
@@ -399,7 +399,7 @@ This function is almost exactly like `writeScriptBin`, but it prepends a shebang
 
 The file's contents will be put into `/nix/store/<store path>/bin/<name>`.
 
-The store path will include the the name, and it will be a directory. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.
+The store path will include the the name, and it will be a directory.
 
 ::: {.example #ex-writeShellScriptBin}
 # Usage of `writeShellScriptBin`
