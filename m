From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama-cpu: 0.40.21 -> 0.40.22
Date: Sat, 12 Dec 2026 04:04:12 +0000
Message-ID: <601157.patch.ecaf61f86a4f@nixpkgs.nixlore.dev>
In-Reply-To: <601157@nixpkgs.nixlore.dev>
References: <601157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601157/commits/ecaf61f86a4f518cc20e49cead14623a53312971
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index c0c410eaa885..7f7c949d4f25 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -112,12 +112,12 @@ let
   # vendored in-tree. Pre-stage the pin (tracks upstream's
   # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
   # instead of trying to clone over the network in the sandbox.
-  llamaCppVersion = "b12973";
+  llamaCppVersion = "b13085";
   llamaCppSrc = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = llamaCppVersion;
-    hash = "sha256-sgTY3x8G5wCiMdUd33k+OYpYAS4Z6Z3jnHBx0GTHZrc=";
+    hash = "sha256-g48L4XlzRq3ONWpZj0LrO69j5eWQRiQHFCT2wgD8vTc=";
   };
 
   wrapperOptions = [
@@ -153,7 +153,7 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.40.21";
+  version = "0.40.22";
 
   __structuredAttrs = true;
 
@@ -161,7 +161,7 @@ goBuild (finalAttrs: {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xz5NVnrMuJIWb5iMhsDB/66d2V4rzuiRJUI7nxVaznk=";
+    hash = "sha256-uk1kQPYOdrcMJlZAIKwBcbn8LALEKEnQIcsMtkBz3As=";
   };
 
   vendorHash = "sha256-uve9hwFUf+AJC05tu8R5jii6llDGyEe3ZCxnnvede78=";
