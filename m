From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel: 2.58.3 -> 2.64.1
Date: Mon, 11 Nov 2024 15:16:55 +0000
Message-ID: <355221.patch.434c4184f8fb@nixpkgs.nixlore.dev>
In-Reply-To: <355221@nixpkgs.nixlore.dev>
References: <355221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355221/commits/434c4184f8fb45de70bcff7d9c005f37fd0dc072
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/console.nix  |  4 +--
 pkgs/by-name/zi/zitadel/package.json | 38 ++++++++++++++--------------
 pkgs/by-name/zi/zitadel/package.nix  |  8 +++---
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index d73d34b8d717..2be396e9f4a6 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -21,7 +21,7 @@ let
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-n6BJ1gSSm66yOGdHcSea/nQbjiHZX2YX2zbFT4o75/4=";
+    hash = "sha256-dhKEgx3q2omg/bxJ93iJ+tyufaCu6JvAI3A7583pb94=";
   };
 in
 mkYarnPackage rec {
@@ -33,7 +33,7 @@ mkYarnPackage rec {
   packageJSON = ./package.json;
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-MWATjfhIbo3cqpzOdXP52f/0Td60n99OTU1Qk6oWmXU=";
+    hash = "sha256-DoTBhHD9qVXjTlAccUzXfdppxUbP3GU2iRv7FVWZNf0=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/zi/zitadel/package.json b/pkgs/by-name/zi/zitadel/package.json
index 70390d87e1d7..bbcb381cf5e4 100644
--- a/pkgs/by-name/zi/zitadel/package.json
+++ b/pkgs/by-name/zi/zitadel/package.json
@@ -28,8 +28,8 @@
     "@fortawesome/angular-fontawesome": "^0.13.0",
     "@fortawesome/fontawesome-svg-core": "^6.4.2",
     "@fortawesome/free-brands-svg-icons": "^6.4.2",
-    "@grpc/grpc-js": "^1.9.3",
-    "@netlify/framework-info": "^9.8.10",
+    "@grpc/grpc-js": "^1.11.2",
+    "@netlify/framework-info": "^9.8.13",
     "@ngx-translate/core": "^15.0.0",
     "angular-oauth2-oidc": "^15.0.1",
     "angularx-qrcode": "^16.0.0",
@@ -42,42 +42,42 @@
     "google-protobuf": "^3.21.2",
     "grpc-web": "^1.4.1",
     "i18n-iso-countries": "^7.7.0",
-    "libphonenumber-js": "^1.10.49",
+    "libphonenumber-js": "^1.11.8",
     "material-design-icons-iconfont": "^6.1.1",
     "moment": "^2.29.4",
     "ngx-color": "^9.0.0",
     "opentype.js": "^1.3.4",
     "rxjs": "~7.8.0",
     "tinycolor2": "^1.6.0",
-    "tslib": "^2.6.2",
-    "uuid": "^9.0.1",
+    "tslib": "^2.7.0",
+    "uuid": "^10.0.0",
     "zone.js": "~0.13.3"
   },
   "devDependencies": {
     "@angular-devkit/build-angular": "^16.2.2",
-    "@angular-eslint/builder": "16.2.0",
-    "@angular-eslint/eslint-plugin": "16.2.0",
-    "@angular-eslint/eslint-plugin-template": "16.2.0",
+    "@angular-eslint/builder": "18.3.0",
+    "@angular-eslint/eslint-plugin": "18.0.0",
+    "@angular-eslint/eslint-plugin-template": "18.0.0",
     "@angular-eslint/schematics": "16.2.0",
-    "@angular-eslint/template-parser": "16.2.0",
-    "@angular/cli": "^16.2.2",
+    "@angular-eslint/template-parser": "18.3.0",
+    "@angular/cli": "^16.2.15",
     "@angular/compiler-cli": "^16.2.5",
-    "@angular/language-service": "^16.2.5",
-    "@bufbuild/buf": "^1.23.1",
+    "@angular/language-service": "^18.2.4",
+    "@bufbuild/buf": "^1.41.0",
     "@types/file-saver": "^2.0.7",
     "@types/google-protobuf": "^3.15.3",
     "@types/jasmine": "~5.1.4",
     "@types/jasminewd2": "~2.0.13",
-    "@types/jsonwebtoken": "^9.0.5",
-    "@types/node": "^20.7.0",
+    "@types/jsonwebtoken": "^9.0.6",
+    "@types/node": "^22.5.5",
     "@types/opentype.js": "^1.3.8",
     "@types/qrcode": "^1.5.2",
-    "@types/uuid": "^9.0.7",
-    "@typescript-eslint/eslint-plugin": "^5.59.11",
+    "@types/uuid": "^10.0.0",
+    "@typescript-eslint/eslint-plugin": "^5.62.0",
     "@typescript-eslint/parser": "^5.60.1",
     "codelyzer": "^6.0.2",
     "eslint": "^8.50.0",
-    "jasmine-core": "~4.6.0",
+    "jasmine-core": "~5.3.0",
     "jasmine-spec-reporter": "~7.0.0",
     "karma": "^6.4.2",
     "karma-chrome-launcher": "^3.2.0",
@@ -85,8 +85,8 @@
     "karma-jasmine": "^5.1.0",
     "karma-jasmine-html-reporter": "^2.1.0",
     "prettier": "^3.1.1",
-    "prettier-plugin-organize-imports": "^3.2.4",
+    "prettier-plugin-organize-imports": "^4.0.0",
     "protractor": "~7.0.0",
-    "typescript": "^5.1.6"
+    "typescript": "5.1"
   }
 }
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index d744ed153c83..a15713c0402c 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -15,14 +15,14 @@
 }:
 
 let
-  version = "2.58.3";
+  version = "2.64.1";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
     rev = "v${version}";
-    hash = "sha256-RXcJwGO8OQ38lbuy2uLTSkh6yUbyqY42FpwgMXC3g6c=";
+    hash = "sha256-Wte36HympuOBySj6uoXMAeptU1uZzRnBHEsf2jrDCrM=";
   };
-  goModulesHash = "sha256-gp17dP67HX7Tx3Gq+kEu9xCYkfs/rGpqLFiKT7cKlrc=";
+  goModulesHash = "sha256-X9j+sJEBoEwTF5RIkt2FZAaPEwEKSkaSb+QLceOoXiM=";
 
   buildZitadelProtocGen = name:
     buildGoModule {
@@ -91,7 +91,7 @@ let
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-KRf11PNn7LtVFjG3NYUtPEJtLNbnxfzR4B69US07B3k=";
+    hash = "sha256-j5SZr1hm1OppNGIjcYjexCEHHOthg2PjzyvqapJdjjg=";
   };
 in
 buildGoModule rec {
