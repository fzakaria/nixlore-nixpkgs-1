From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.fileset: Add an additional argument in the design docs
Date: Wed, 01 Nov 2023 21:40:30 +0000
Message-ID: <264892.patch.2312523ab389@nixpkgs.nixlore.dev>
In-Reply-To: <264892@nixpkgs.nixlore.dev>
References: <264892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264892/commits/2312523ab389cf6e5800ca7b9f7a368ccb964b97
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/README.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index ebe13f08fdef..16ab58e2f266 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -225,6 +225,9 @@ Arguments:
   This use case makes little sense for files that are already in the store.
   This should be a separate abstraction as e.g. `pkgs.drvLayout` instead, which could have a similar interface but be specific to derivations.
   Additional capabilities could be supported that can't be done at evaluation time, such as renaming files, creating new directories, setting executable bits, etc.
+- (+) An API for filtering/transforming Nix store paths could be much more powerful,
+  because it's not limited to just what is possible at evaluation time with `builtins.path`.
+  Operations such as moving and adding files would be supported.
 
 ### Single files
 
