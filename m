From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: 2025.122.141614 -> 2025.213.180858
Date: Tue, 18 Feb 2025 09:54:56 +0000
Message-ID: <383068.patch.8208ab2c8e7e@nixpkgs.nixlore.dev>
In-Reply-To: <383068@nixpkgs.nixlore.dev>
References: <383068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383068/commits/8208ab2c8e7e8956df46f793661b39f488897919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package-lock.json | 64 +++++++++++-----------
 pkgs/by-name/su/sunshine/package.nix       |  6 +-
 2 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package-lock.json b/pkgs/by-name/su/sunshine/package-lock.json
index a9fe445c26bc..616e78a07502 100644
--- a/pkgs/by-name/su/sunshine/package-lock.json
+++ b/pkgs/by-name/su/sunshine/package-lock.json
@@ -10,12 +10,12 @@
       "dependencies": {
         "@lizardbyte/shared-web": "2024.921.191855",
         "vue": "3.5.13",
-        "vue-i18n": "11.0.1"
+        "vue-i18n": "11.1.1"
       },
       "devDependencies": {
         "@vitejs/plugin-vue": "4.6.2",
         "serve": "14.2.3",
-        "vite": "4.5.2",
+        "vite": "4.5.9",
         "vite-plugin-ejs": "1.6.4"
       }
     },
@@ -38,12 +38,12 @@
       }
     },
     "node_modules/@babel/parser": {
-      "version": "7.26.5",
-      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.5.tgz",
-      "integrity": "sha512-SRJ4jYmXRqV1/Xc+TIVG84WjHBXKlxO9sHQnA2Pf12QQEAp1LOh6kDzNHXcUnbH1QI0FDoPPVOt+vyUDucxpaw==",
+      "version": "7.26.9",
+      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.9.tgz",
+      "integrity": "sha512-81NWa1njQblgZbQHxWHpxxCzNsa3ZwvFqpUg7P+NNUU6f3UU2jBEg4OlF/J6rl8+PQGh1q6/zWScd001YwcA5A==",
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.26.5"
+        "@babel/types": "^7.26.9"
       },
       "bin": {
         "parser": "bin/babel-parser.js"
@@ -53,9 +53,9 @@
       }
     },
     "node_modules/@babel/types": {
-      "version": "7.26.5",
-      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.5.tgz",
-      "integrity": "sha512-L6mZmwFDK6Cjh1nRCLXpa6no13ZIioJDz7mdkzHv399pThrTa/k0nUlNaenOeh2kWu/iaOQYElEpKPUswUa9Vg==",
+      "version": "7.26.9",
+      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.9.tgz",
+      "integrity": "sha512-Y3IR1cRnOxOCDvMmNiym7XpXQ93iGDDPHx+Zj+NM+rg0fBaShfQLkg+hKPaZCEvg5N/LeCo4+Rj/i3FuJsIQaw==",
       "license": "MIT",
       "dependencies": {
         "@babel/helper-string-parser": "^7.25.9",
@@ -449,13 +449,13 @@
       }
     },
     "node_modules/@intlify/core-base": {
-      "version": "11.0.1",
-      "resolved": "https://registry.npmjs.org/@intlify/core-base/-/core-base-11.0.1.tgz",
-      "integrity": "sha512-NAmhw1l/llM0HZRpagR/ChJTNymW4ll6/4EDSJML5c8L5Hl/+k6UyF8EIgE6DeHpfheQujkSRngauViHqq6jJQ==",
+      "version": "11.1.1",
+      "resolved": "https://registry.npmjs.org/@intlify/core-base/-/core-base-11.1.1.tgz",
+      "integrity": "sha512-bb8gZvoeKExCI2r/NVCK9E4YyOkvYGaSCPxVZe8T0jz8aX+dHEOZWxK06Z/Y9mWRkJfBiCH4aOhDF1yr1t5J8Q==",
       "license": "MIT",
       "dependencies": {
-        "@intlify/message-compiler": "11.0.1",
-        "@intlify/shared": "11.0.1"
+        "@intlify/message-compiler": "11.1.1",
+        "@intlify/shared": "11.1.1"
       },
       "engines": {
         "node": ">= 16"
@@ -465,12 +465,12 @@
       }
     },
     "node_modules/@intlify/message-compiler": {
-      "version": "11.0.1",
-      "resolved": "https://registry.npmjs.org/@intlify/message-compiler/-/message-compiler-11.0.1.tgz",
-      "integrity": "sha512-5RFH8x+Mn3mbjcHXnb6KCXGiczBdiQkWkv99iiA0JpKrNuTAQeW59Pjq/uObMB0eR0shnKYGTkIJxum+DbL3sw==",
+      "version": "11.1.1",
+      "resolved": "https://registry.npmjs.org/@intlify/message-compiler/-/message-compiler-11.1.1.tgz",
+      "integrity": "sha512-4iEsUZ3aF7jXY19CJFN5VP+pPyLITD9FVsjB13z9TU1UxaZLlFsmNhvRxlPDSOfHAP5RpNF2QKKdZ3DHVf4Yzw==",
       "license": "MIT",
       "dependencies": {
-        "@intlify/shared": "11.0.1",
+        "@intlify/shared": "11.1.1",
         "source-map-js": "^1.0.2"
       },
       "engines": {
@@ -481,9 +481,9 @@
       }
     },
     "node_modules/@intlify/shared": {
-      "version": "11.0.1",
-      "resolved": "https://registry.npmjs.org/@intlify/shared/-/shared-11.0.1.tgz",
-      "integrity": "sha512-lH164+aDDptHZ3dBDbIhRa1dOPQUp+83iugpc+1upTOWCnwyC1PVis6rSWNMMJ8VQxvtHQB9JMib48K55y0PvQ==",
+      "version": "11.1.1",
+      "resolved": "https://registry.npmjs.org/@intlify/shared/-/shared-11.1.1.tgz",
+      "integrity": "sha512-2kGiWoXaeV8HZlhU/Nml12oTbhv7j2ufsJ5vQaa0VTjzUmZVdd/nmKFRAOJ/FtjO90Qba5AnZDwsrY7ZND5udA==",
       "license": "MIT",
       "engines": {
         "node": ">= 16"
@@ -1612,9 +1612,9 @@
       "license": "ISC"
     },
     "node_modules/postcss": {
-      "version": "8.5.1",
-      "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.1.tgz",
-      "integrity": "sha512-6oz2beyjc5VMn/KV1pPw8fliQkhBXrVn1Z3TVyqZxU8kZpzEKhBdmCFqI6ZbmGtamQvQGuU1sgPTk8ZrXDD7jQ==",
+      "version": "8.5.2",
+      "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.2.tgz",
+      "integrity": "sha512-MjOadfU3Ys9KYoX0AdkBlFEF1Vx37uCCeN4ZHnmwm9FfpbsGWMZeBLMmmpY+6Ocqod7mkdZ0DT31OlbsFrLlkA==",
       "funding": [
         {
           "type": "opencollective",
@@ -1957,9 +1957,9 @@
       }
     },
     "node_modules/vite": {
-      "version": "4.5.2",
-      "resolved": "https://registry.npmjs.org/vite/-/vite-4.5.2.tgz",
-      "integrity": "sha512-tBCZBNSBbHQkaGyhGCDUGqeo2ph8Fstyp6FMSvTtsXeZSPpSMGlviAOav2hxVTqFcx8Hj/twtWKsMJXNY0xI8w==",
+      "version": "4.5.9",
+      "resolved": "https://registry.npmjs.org/vite/-/vite-4.5.9.tgz",
+      "integrity": "sha512-qK9W4xjgD3gXbC0NmdNFFnVFLMWSNiR3swj957yutwzzN16xF/E7nmtAyp1rT9hviDroQANjE4HK3H4WqWdFtw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2044,13 +2044,13 @@
       }
     },
     "node_modules/vue-i18n": {
-      "version": "11.0.1",
-      "resolved": "https://registry.npmjs.org/vue-i18n/-/vue-i18n-11.0.1.tgz",
-      "integrity": "sha512-pWAT8CusK8q9/EpN7V3oxwHwxWm6+Kp2PeTZmRGvdZTkUzMQDpbbmHp0TwQ8xw04XKm23cr6B4GL72y3W8Yekg==",
+      "version": "11.1.1",
+      "resolved": "https://registry.npmjs.org/vue-i18n/-/vue-i18n-11.1.1.tgz",
+      "integrity": "sha512-0P6DkKy96R4Wh2sIZJEHw8ivnlD1pnB6Ib/eldoF1SUpQutfKZv6aMqZwICS1gW0rwq24ZSXw7y3jW+PRVYqWA==",
       "license": "MIT",
       "dependencies": {
-        "@intlify/core-base": "11.0.1",
-        "@intlify/shared": "11.0.1",
+        "@intlify/core-base": "11.1.1",
+        "@intlify/shared": "11.1.1",
         "@vue/devtools-api": "^6.5.0"
       },
       "engines": {
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 87f47b53f2d5..555e0f3ea7aa 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -55,13 +55,13 @@ let
 in
 stdenv'.mkDerivation rec {
   pname = "sunshine";
-  version = "2025.122.141614";
+  version = "2025.213.180858";
 
   src = fetchFromGitHub {
     owner = "LizardByte";
     repo = "Sunshine";
     tag = "v${version}";
-    hash = "sha256-rHf+lj5dycXA//fu3RPuimYz2hrJnoVt7GA2xuHGXJk=";
+    hash = "sha256-LdCb0nGlwATcUfaBZaoCOVH9OuC4EbLMoZIjwJbd87s=";
     fetchSubmodules = true;
   };
 
@@ -69,7 +69,7 @@ stdenv'.mkDerivation rec {
   ui = buildNpmPackage {
     inherit src version;
     pname = "sunshine-ui";
-    npmDepsHash = "sha256-sWCmx1dMEyRyuYeeuqAjHZLVnckskgQO4saFM64s4Y4=";
+    npmDepsHash = "sha256-pS+MCsBez31lXKq7eNdUUwlM0faGFcVl3X2jAbHFSlw=";
 
     # use generated package-lock.json as upstream does not provide one
     postPatch = ''
