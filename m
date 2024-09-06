From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grammar
Date: Fri, 06 Sep 2024 08:19:38 +0000
Message-ID: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
In-Reply-To: <340019@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019/commits/19c2107c4576aa1fa44ede7fec50f9c373e47c9a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 3ad0651a2e87..2996686cde40 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -262,7 +262,7 @@ This function replaces the npm dependency references in `package.json` and `pack
 How each dependency is fetched can be customized with the `fetcherOpts` argument.
 
 This is a simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nixpkgs.
-There is no need to specify a `hash`; since it relies entirely on the integrity hashes already present in the `package-lock.json` file.
+There is no need to specify a `hash`, since it relies entirely on the integrity hashes already present in the `package-lock.json` file.
 
 ##### Inputs {#javascript-buildNpmPackage-inputs}
 
