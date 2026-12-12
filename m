From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.175.0 -> 0.177.3
Date: Sat, 12 Dec 2026 01:43:20 +0000
Message-ID: <601122.patch.98d66418fbcb@nixpkgs.nixlore.dev>
In-Reply-To: <601122@nixpkgs.nixlore.dev>
References: <601122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601122/commits/98d66418fbcbc7f98bc121fc9f69bb64c1c7ff16
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 2928f54b0747..c1e4442f130d 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.175.0";
+  version = "0.177.3";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-LKMtupZo+jW1wm+xZQYoWH6YUeEil71sVrdVUQDe1fo=";
+    hash = "sha256-+F6+o65JDjYEDPFZ0GNbDdnQuarpK1mVULhpjVS+3P0=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "e238de1bcd1053af0d24da373a37391f5dd4df63";
+  buildCommit = "58a34cdec07973026e933ce8ee6d436df11d22b9";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-djG9FMcOASdj817K+L/IXQdiMhFHh0NJZaE/TrnmnjU=";
+  cargoHash = "sha256-VhI0Y14sF+WoMW8TF6tJe1/Km1qcJ0P582tU1Z3zsqs=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
