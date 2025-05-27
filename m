From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.fileset: fix typos
Date: Tue, 27 May 2025 14:02:14 +0000
Message-ID: <411409.patch.13300714824b@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409/commits/13300714824b2582d0106ecf6b6a5857f5c1381e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 342b284e1f71..3fe9fe8f4665 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -112,7 +112,7 @@ rec {
       filesetV2:
       filesetV2
       // {
-        # All v1 file sets are not the new empty file set
+        # All v2 file sets are not the new empty file set
         _internalIsEmptyWithoutBase = false;
         _internalVersion = 3;
       }
@@ -291,7 +291,7 @@ rec {
       mapAttrs (name: value: null) (readDir path) // value;
 
   /**
-    A normalisation of a filesetTree suitable filtering with `builtins.path`:
+    A normalisation of a filesetTree suitable for filtering with `builtins.path`:
     - Replace all directories that have no files with `null`.
       This removes directories that would be empty
     - Replace all directories with all files with `"directory"`.
