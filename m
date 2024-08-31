From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] php83: 8.3.9 -> 8.3.10
Date: Sat, 31 Aug 2024 14:15:16 +0000
Message-ID: <338633.patch.e14a73a48fbf@nixpkgs.nixlore.dev>
In-Reply-To: <338633@nixpkgs.nixlore.dev>
References: <338633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338633/commits/e14a73a48fbf880e512f3b50ac3273ad408c34da
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f20174de43f75635cc32283b2ec95e7dabeb4a02)
---
 pkgs/development/interpreters/php/8.3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.3.nix b/pkgs/development/interpreters/php/8.3.nix
index 53c720a01346..c7cac06ad24c 100644
--- a/pkgs/development/interpreters/php/8.3.nix
+++ b/pkgs/development/interpreters/php/8.3.nix
@@ -2,8 +2,8 @@
 
 let
   base = callPackage ./generic.nix (_args // {
-    version = "8.3.9";
-    hash = "sha256-lu3G2Ct1A6ZlBUH8R3q9VFbfKN+qjJOI/54x2f4eMRI=";
+    version = "8.3.10";
+    hash = "sha256-5YQZnDULRjQ8NwabucwgrYk8sEx0fIme8bBercDuo7A=";
   });
 in
 base.withExtensions ({ all, ... }: with all; ([
