From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/just: fix link
Date: Thu, 24 Oct 2024 07:02:14 +0000
Message-ID: <350882.patch.5dc0f222b4f4@nixpkgs.nixlore.dev>
In-Reply-To: <350882@nixpkgs.nixlore.dev>
References: <350882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350882/commits/5dc0f222b4f4f3b4a0e55bdb35ac6acee64177bb
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related:
https://github.com/casey/just/issues/2368
---
 doc/hooks/just.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/just.section.md b/doc/hooks/just.section.md
index 0eb4864ac74b..b01a0d04e4cf 100644
--- a/doc/hooks/just.section.md
+++ b/doc/hooks/just.section.md
@@ -6,7 +6,7 @@ This setup hook attempts to use [the `just` command runner](https://just.systems
 
 ## `buildPhase` {#just-hook-buildPhase}
 
-This phase attempts to invoke `just` with [the default recipe](https://just.systems/man/en/chapter_23.html).
+This phase attempts to invoke `just` with [the default recipe](https://just.systems/man/en/the-default-recipe.html).
 
 []{#just-hook-dontUseJustBuild} This behavior can be disabled by setting `dontUseJustBuild` to `true`.
 
