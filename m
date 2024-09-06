From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] typo
Date: Fri, 06 Sep 2024 08:19:37 +0000
Message-ID: <340019.patch.406f21e74c19@nixpkgs.nixlore.dev>
In-Reply-To: <340019@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019/commits/406f21e74c190707ed047c76a4aadd71bfa23d04
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 30cfe47395fe..3ad0651a2e87 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -261,7 +261,7 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
 This function replaces the npm dependency references in `package.json` and `package-lock.json` with paths to the Nix store.
 How each dependency is fetched can be customized with the `fetcherOpts` argument.
 
-This is simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nix.
+This is a simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nixpkgs.
 There is no need to specify a `hash`; since it relies entirely on the integrity hashes already present in the `package-lock.json` file.
 
 ##### Inputs {#javascript-buildNpmPackage-inputs}
