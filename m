From: "Alexei Pastuchov" <info@maximka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set prefetch-npm-deps link correctly
Date: Mon, 17 Feb 2025 07:06:42 +0000
Message-ID: <382764.patch.fa1c5ef120e3@nixpkgs.nixlore.dev>
In-Reply-To: <382764@nixpkgs.nixlore.dev>
References: <382764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382764/commits/fa1c5ef120e32e67b54fc916ec45e242898720e9
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 9acfd4181108..5ccb4aca80b3 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -220,7 +220,7 @@ If these are not defined, `npm pack` may miss some files, and no binaries will b
 
 #### Arguments {#javascript-buildNpmPackage-arguments}
 
-* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
+* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#prefetch-npm-deps-javascript-buildnpmpackage-prefetch-npm-deps).
 * `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
 * `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
 * `npmWorkspace`: The workspace directory within the project to build and install.
