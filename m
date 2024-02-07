From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mkdocs-git-revision-date-localized-plugin: fix tests
Date: Wed, 07 Feb 2024 22:17:14 +0000
Message-ID: <287073.patch.7fdbee27e536@nixpkgs.nixlore.dev>
In-Reply-To: <287073@nixpkgs.nixlore.dev>
References: <287073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287073/commits/7fdbee27e53676dce3fd2e04d35fca906f088a41
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/timvink/mkdocs-git-revision-date-localized-plugin/commit/f11450f8ca0b0d0867f00ce2c2f391f2957ddc76
---
 .../mkdocs-git-revision-date-localized-plugin/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
index d386b1cb05da..9797c226b141 100644
--- a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, babel
 , gitpython
 , mkdocs
 , pytz
@@ -24,6 +25,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    babel
     gitpython
     mkdocs
     pytz
