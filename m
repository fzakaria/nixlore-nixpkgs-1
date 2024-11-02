From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/languages-frameworks/java: remove reference to oraclejdk
Date: Sat, 02 Nov 2024 02:43:02 +0000
Message-ID: <353043.patch.c0d9ad3ec405@nixpkgs.nixlore.dev>
In-Reply-To: <353043@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043/commits/c0d9ad3ec405593ac12fcfa57355186e6961b56f
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About to be removed, and this doesn't look true anymore.
---
 doc/languages-frameworks/java.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index 6d56ffcd4503..5208a6388a32 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -33,8 +33,7 @@ stdenv.mkDerivation {
 ```
 
 Note that `jdk` is an alias for the OpenJDK (self-built where available,
-or pre-built via Zulu). Platforms with OpenJDK not (yet) in Nixpkgs
-(`Aarch32`, `Aarch64`) point to the (unfree) `oraclejdk`.
+or pre-built via Zulu).
 
 Also note that not using `stripJavaArchivesHook` will likely cause the
 generated `.jar` files to be non-deterministic, which is not optimal.
