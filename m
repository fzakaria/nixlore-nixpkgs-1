From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] php83: 8.3.10 -> 8.3.11
Date: Sat, 31 Aug 2024 14:15:17 +0000
Message-ID: <338633.patch.6a74b22fb8ff@nixpkgs.nixlore.dev>
In-Reply-To: <338633@nixpkgs.nixlore.dev>
References: <338633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338633/commits/6a74b22fb8ff9d1104ed5f85e186c8aebaf4ed42
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19f1cc65bdefe395d90c28958bd1136a0bd2a20f)
---
 pkgs/development/interpreters/php/8.3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.3.nix b/pkgs/development/interpreters/php/8.3.nix
index c7cac06ad24c..bb314d4e854d 100644
--- a/pkgs/development/interpreters/php/8.3.nix
+++ b/pkgs/development/interpreters/php/8.3.nix
@@ -2,8 +2,8 @@
 
 let
   base = callPackage ./generic.nix (_args // {
-    version = "8.3.10";
-    hash = "sha256-5YQZnDULRjQ8NwabucwgrYk8sEx0fIme8bBercDuo7A=";
+    version = "8.3.11";
+    hash = "sha256-ZkDiRVCAqJrcQdTle7BPjCv7fuxif+GZr5c7/zTX8O4=";
   });
 in
 base.withExtensions ({ all, ... }: with all; ([
