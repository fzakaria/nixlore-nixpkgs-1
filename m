From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <Alberto.Merino@uclm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartero: 0.2.1 -> 0.2.2
Date: Mon, 05 May 2025 15:37:42 +0000
Message-ID: <404402.patch.b3cc8060ab95@nixpkgs.nixlore.dev>
In-Reply-To: <404402@nixpkgs.nixlore.dev>
References: <404402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404402/commits/b3cc8060ab951b2755c4695c9db8edff0133d783
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartero/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
index f0ad73d8a5cf..5c0cc6df71ce 100644
--- a/pkgs/by-name/ca/cartero/package.nix
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -18,18 +18,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cartero";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "danirod";
     repo = "cartero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EJhp/UQmD5Otf3n7wpd3s4oKt9g02q29tZA6bGKMQc8=";
+    hash = "sha256-WQ1pGAIFOwXZ+cokHTBPkFrTGikqpEYxK7J5LFqoeH0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-szzQNFF+jMn7YLMjbmpM624T+qK0I++dNnZnJcPKZrw=";
+    hash = "sha256-vmpBZqRo3Wc7E1d/UzZWDfV96cI9WaSykdxEOTN9KvU=";
   };
 
   nativeBuildInputs = [
