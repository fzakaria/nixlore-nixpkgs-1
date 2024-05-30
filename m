From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/languages-frameworks/nim: fix buildNimPackage example
Date: Thu, 30 May 2024 06:36:35 +0000
Message-ID: <315810.patch.819d19e61f91@nixpkgs.nixlore.dev>
In-Reply-To: <315810@nixpkgs.nixlore.dev>
References: <315810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315810/commits/819d19e61f9104ad793c3e8a8133d0244b844204
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #287355
---
 doc/languages-frameworks/nim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index c9e5c51e530e..71e3ae25a86d 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -7,7 +7,7 @@ The following example shows a Nim program that depends only on Nim libraries:
 ```nix
 { lib, buildNimPackage, fetchFromGitHub }:
 
-buildNimPackage { } (finalAttrs: {
+buildNimPackage (finalAttrs: {
   pname = "ttop";
   version = "1.2.7";
 
