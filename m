From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docs: update JS section after the addition of `packageJSON` attribute
Date: Thu, 01 May 2025 21:07:13 +0000
Message-ID: <403450.patch.cf9e5bad4d70@nixpkgs.nixlore.dev>
In-Reply-To: <403450@nixpkgs.nixlore.dev>
References: <403450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403450/commits/cf9e5bad4d7070fa487bd6fa603c47157c9543da
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 0de89aa81b46..a41c0200964f 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -245,6 +245,7 @@ If these are not defined, `npm pack` may miss some files, and no binaries will b
 * `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `package.json`.
 * `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`. Defaults to `pkgs.nodejs`.
 * `npmDeps`: The dependencies used to build the npm package. Especially useful to not have to recompute workspace dependencies.
+* `packageJSON`: Optional path to the `package.json` to trigger rebuilds on source changes.
 
 #### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
 
