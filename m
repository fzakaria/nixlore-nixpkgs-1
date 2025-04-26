From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove useFetchCargoVendor
Date: Sat, 26 Apr 2025 22:27:23 +0000
Message-ID: <402152.patch.76c5b6cc002a@nixpkgs.nixlore.dev>
In-Reply-To: <402152@nixpkgs.nixlore.dev>
References: <402152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402152/commits/76c5b6cc002a96d9cc10bf9cf052357d5ef022d5
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/tauri.section.md               | 1 -
 doc/languages-frameworks/rust.section.md | 3 ---
 2 files changed, 4 deletions(-)

diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
index b46b738d5c88..8382d8c27316 100644
--- a/doc/hooks/tauri.section.md
+++ b/doc/hooks/tauri.section.md
@@ -26,7 +26,6 @@ In Nixpkgs, `cargo-tauri.hook` overrides the default build and install phases.
 rustPlatform.buildRustPackage (finalAttrs: {
   # ...
 
-  useFetchCargoVendor = true;
   cargoHash = "...";
 
   # Assuming our app's frontend uses `npm` as a package manager
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 9f1f0603523a..5078de14d80f 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -39,7 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";
 
   meta = {
@@ -113,7 +112,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-aDQA4A5mScX9or3Lyiv/5GyAehidnpKKE0grhbP1Ctc=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-iDYh52rj1M5Uupvbx2WeDd/jvQZ+2A50V5rp5e2t7q4=";
   cargoDepsName = finalAttrs.pname;
 
@@ -1011,7 +1009,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";
 
   # Tests require network access. Skipping.
