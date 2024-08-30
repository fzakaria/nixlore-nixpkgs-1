From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lspce: 1.1.0-unstable-2024-07-29 -> 0.3.0-unstable-2024-08-24
Date: Fri, 30 Aug 2024 17:21:48 +0000
Message-ID: <338438.patch.27827e5f89dd@nixpkgs.nixlore.dev>
In-Reply-To: <338438@nixpkgs.nixlore.dev>
References: <338438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338438/commits/27827e5f89ddb8b627ec8d8ff22a694b1baef60a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/lspce/module.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
index cd2ed9b87368..cc28d0967216 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
@@ -10,16 +10,16 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "lspce-module";
-  version = "1.1.0-unstable-2024-07-29";
+  version = "0.3.0-unstable-2024-08-24";
 
   src = fetchFromGitHub {
     owner = "zbelial";
     repo = "lspce";
-    rev = "e954e4d77aeb45deb14182631f3d5aa9bcc9e587";
-    hash = "sha256-9AUffkdgvVbHRIrHQPVl36plIfGxf3vsN9JCuFe0P6Q=";
+    rev = "3c82140d31957e6ef8c15dba2afb15974021688a";
+    hash = "sha256-1locQgxWVKX2aLZUhmXSlP9luddIPtPS3qTQhgRoocE=";
   };
 
-  cargoHash = "sha256-wrrdXX/rEVxmHdyblm4I9iHD3bPoDd1KlBe3ODeGFeM=";
+  cargoHash = "sha256-8fXf5d7PG4+IJdXA5okJlC10K1pl6fqtaeAtAug48Z8=";
 
   checkFlags = [
     # flaky test
