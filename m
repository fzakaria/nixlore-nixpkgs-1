From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 2.2.2 -> 2.2.8
Date: Wed, 05 Mar 2025 13:48:39 +0000
Message-ID: <387298.patch.ab17ef95165b@nixpkgs.nixlore.dev>
In-Reply-To: <387298@nixpkgs.nixlore.dev>
References: <387298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387298/commits/ab17ef95165b0c61c8687ec32ef0bf283184b19e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vue-language-server/package-lock.json  | 57 ++++++++++---------
 .../vu/vue-language-server/package.nix        |  6 +-
 2 files changed, 32 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package-lock.json b/pkgs/by-name/vu/vue-language-server/package-lock.json
index 1241ced42b73..85bc64d9448c 100644
--- a/pkgs/by-name/vu/vue-language-server/package-lock.json
+++ b/pkgs/by-name/vu/vue-language-server/package-lock.json
@@ -1,20 +1,20 @@
 {
 	"name": "@vue/language-server",
-	"version": "2.2.2",
+	"version": "2.2.8",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@vue/language-server",
-			"version": "2.2.2",
+			"version": "2.2.8",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
 				"@volar/language-server": "~2.4.11",
 				"@volar/test-utils": "~2.4.11",
-				"@vue/language-core": "2.2.2",
-				"@vue/language-service": "2.2.2",
-				"@vue/typescript-plugin": "2.2.2",
+				"@vue/language-core": "2.2.8",
+				"@vue/language-service": "2.2.8",
+				"@vue/typescript-plugin": "2.2.8",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			},
@@ -249,9 +249,9 @@
 			}
 		},
 		"node_modules/@vue/language-core": {
-			"version": "2.2.2",
-			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.2.2.tgz",
-			"integrity": "sha512-QotO41kurE5PLf3vrNgGTk3QswO2PdUFjBwNiOi7zMmGhwb25PSTh9hD1MCgKC06AVv+8sZQvlL3Do4TTVHSiQ==",
+			"version": "2.2.8",
+			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.2.8.tgz",
+			"integrity": "sha512-rrzB0wPGBvcwaSNRriVWdNAbHQWSf0NlGqgKHK5mEkXpefjUlVRP62u03KvwZpvKVjRnBIQ/Lwre+Mx9N6juUQ==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
@@ -273,18 +273,18 @@
 			}
 		},
 		"node_modules/@vue/language-service": {
-			"version": "2.2.2",
-			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.2.2.tgz",
-			"integrity": "sha512-TRCGRgJJ6v+qCtpHrwKkwol7VpcmyfjYDP5j5lRNWmyb8SRB3bKYqmshMYzDuL8YfT5tOxmSRVstDKYV7mucXA==",
+			"version": "2.2.8",
+			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.2.8.tgz",
+			"integrity": "sha512-MQYpg7ZcnndCTr92a4LV50w6O4rJh6kGHrGv2vBQsRtSDJDy9tq7jSdE2lzqXMYfEGUekufNr7lvmOBPkjFblw==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
 				"@volar/language-service": "~2.4.11",
 				"@volar/typescript": "~2.4.11",
 				"@vue/compiler-dom": "^3.5.0",
-				"@vue/language-core": "2.2.2",
+				"@vue/language-core": "2.2.8",
 				"@vue/shared": "^3.5.0",
-				"@vue/typescript-plugin": "2.2.2",
+				"@vue/typescript-plugin": "2.2.8",
 				"alien-signals": "^1.0.3",
 				"path-browserify": "^1.0.1",
 				"volar-service-css": "0.0.62",
@@ -295,6 +295,7 @@
 				"volar-service-pug-beautify": "0.0.62",
 				"volar-service-typescript": "0.0.62",
 				"volar-service-typescript-twoslash-queries": "0.0.62",
+				"vscode-css-languageservice": "^6.3.1",
 				"vscode-html-languageservice": "^5.2.0",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
@@ -307,13 +308,13 @@
 			"license": "MIT"
 		},
 		"node_modules/@vue/typescript-plugin": {
-			"version": "2.2.2",
-			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.2.2.tgz",
-			"integrity": "sha512-M/fNR/M4Rt+jm7Vmv21sPoHNM7MLYC7QjW5gqmP9y6HGmIlxOubqXYIqddeEnikmEsOc3linykEAxAIVxfIvbA==",
+			"version": "2.2.8",
+			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.2.8.tgz",
+			"integrity": "sha512-9fzhFYrzIsPm5Qylv6yBmV1tISqkUhE1PD5uBwkeLCxIwNUjIbnGBdN8HszDa1ZWFWuBsbQpx7FxmV7vQincDw==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/typescript": "~2.4.11",
-				"@vue/language-core": "2.2.2",
+				"@vue/language-core": "2.2.8",
 				"@vue/shared": "^3.5.0"
 			}
 		},
@@ -364,13 +365,13 @@
 			}
 		},
 		"node_modules/call-bound": {
-			"version": "1.0.3",
-			"resolved": "https://registry.npmjs.org/call-bound/-/call-bound-1.0.3.tgz",
-			"integrity": "sha512-YTd+6wGlNlPxSuri7Y6X8tY2dmm12UMH66RpKMhiX6rsk5wXXnYgbUcOt8kiS31/AjfoTOvCsE+w8nZQLQnzHA==",
+			"version": "1.0.4",
+			"resolved": "https://registry.npmjs.org/call-bound/-/call-bound-1.0.4.tgz",
+			"integrity": "sha512-+ys997U96po4Kx/ABpBCqhA9EuxJaQWDQg7295H4hBphv3IZg0boBKuwYpt4YXp6MZ5AmZQnU/tyMTlRpaSejg==",
 			"license": "MIT",
 			"dependencies": {
-				"call-bind-apply-helpers": "^1.0.1",
-				"get-intrinsic": "^1.2.6"
+				"call-bind-apply-helpers": "^1.0.2",
+				"get-intrinsic": "^1.3.0"
 			},
 			"engines": {
 				"node": ">= 0.4"
@@ -482,17 +483,17 @@
 			}
 		},
 		"node_modules/get-intrinsic": {
-			"version": "1.2.7",
-			"resolved": "https://registry.npmjs.org/get-intrinsic/-/get-intrinsic-1.2.7.tgz",
-			"integrity": "sha512-VW6Pxhsrk0KAOqs3WEd0klDiF/+V7gQOpAvY1jVU/LHmaD/kQO4523aiJuikX/QAKYiW6x8Jh+RJej1almdtCA==",
+			"version": "1.3.0",
+			"resolved": "https://registry.npmjs.org/get-intrinsic/-/get-intrinsic-1.3.0.tgz",
+			"integrity": "sha512-9fSjSaos/fRIVIp+xSJlE6lfwhES7LNtKaCBIamHsjr2na1BiABJPo0mOjjz8GJDURarmCPGqaiVg5mfjb98CQ==",
 			"license": "MIT",
 			"dependencies": {
-				"call-bind-apply-helpers": "^1.0.1",
+				"call-bind-apply-helpers": "^1.0.2",
 				"es-define-property": "^1.0.1",
 				"es-errors": "^1.3.0",
-				"es-object-atoms": "^1.0.0",
+				"es-object-atoms": "^1.1.1",
 				"function-bind": "^1.1.2",
-				"get-proto": "^1.0.0",
+				"get-proto": "^1.0.1",
 				"gopd": "^1.2.0",
 				"has-symbols": "^1.1.0",
 				"hasown": "^2.0.2",
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index c1ed4dea0606..f8fe74571342 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "vue-language-server";
-  version = "2.2.2";
+  version = "2.2.8";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@vue/language-server/-/language-server-${version}.tgz";
-    hash = "sha256-lQvyGh3mvw7VjKDdNYyY1v2kL6tYSiOWD7DBax21BZQ=";
+    hash = "sha256-bgec/0/QmuDd7Nh+LdYnmb95ss6Hv685Nf7XNONOTcs=";
   };
 
-  npmDepsHash = "sha256-Vnlv4gJZPTPLKfCp0elfsVZulFdz5k6n9aA3x82rKMQ=";
+  npmDepsHash = "sha256-GqIIVS5I21uF2JIUTNs6tkbII6KQ/2xnDoXaTYxahME=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
