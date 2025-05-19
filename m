From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gradio: 5.29.0 -> 5.29.1
Date: Mon, 19 May 2025 23:10:23 +0000
Message-ID: <408890.patch.9d60ea85ff1b@nixpkgs.nixlore.dev>
In-Reply-To: <408890@nixpkgs.nixlore.dev>
References: <408890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408890/commits/9d60ea85ff1bced4d23ad3b182af9f346667d2c7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gradio-app/gradio/compare/refs/tags/gradio@5.29.0...refs/tags/gradio@5.29.1

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio@5.29.1
---
 pkgs/development/python-modules/gradio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index f24844b6b1b6..3cc2be55271e 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -73,14 +73,14 @@
 
 buildPythonPackage rec {
   pname = "gradio";
-  version = "5.29.0";
+  version = "5.29.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gradio-app";
     repo = "gradio";
     tag = "gradio@${version}";
-    hash = "sha256-zNqWJHnjWezueev5J2Ew8FsbHXUBDkfjCOmWhJJng8k=";
+    hash = "sha256-nL+m64JTLRS5UOB9WSl7lpsw8v0Vzkt7XWGl9a08Xko=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
