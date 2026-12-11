From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcraft: 0.23.1 -> 0.23.2
Date: Fri, 11 Dec 2026 17:24:47 +0000
Message-ID: <600918.patch.d309b9a94598@nixpkgs.nixlore.dev>
In-Reply-To: <600918@nixpkgs.nixlore.dev>
References: <600918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600918/commits/d309b9a94598d4219c0cec545196e69b48b6c7fa
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/storytold/pdfcraft/compare/v0.23.1...v0.23.2

Changelog: https://github.com/storytold/pdfcraft/releases/tag/v0.23.2
---
 pkgs/by-name/pd/pdfcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index 6a48fbb63fb5..e72ce6d87799 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -35,16 +35,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pdfcraft";
-  version = "0.23.1";
+  version = "0.23.2";
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "pdfcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Qkuzall+VKonPWw3joFYtlVq/eri5hFhgS+avOeoPc=";
+    hash = "sha256-vtTyfe4I65pcPxSBg9jaXex8LF9s23sFitPBT3/GXOw=";
   };
 
-  cargoHash = "sha256-Lv0SSPqxq0lJE3zb0JCQKz1hSjnSThdxZnkqb54fO04=";
+  cargoHash = "sha256-XmJ1BXzxoIokmqZmYdVOMMfn2XkcVBwjH9N8ZlraGOs=";
 
   # [[patch.unused]] entries in Cargo.toml (egui forks, krilla) break cargo --offline in the sandbox.
   postPatch = ''
