From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffenator2: 0.5.0 -> 0.5.1
Date: Fri, 11 Dec 2026 13:22:01 +0000
Message-ID: <600797.patch.597d2dce3485@nixpkgs.nixlore.dev>
In-Reply-To: <600797@nixpkgs.nixlore.dev>
References: <600797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600797/commits/597d2dce3485789789909843aebeee3d4db59f9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb45b9cda404cec61b8cdaed6fcc4e9bda67befa)
---
 pkgs/development/python-modules/diffenator2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffenator2/default.nix b/pkgs/development/python-modules/diffenator2/default.nix
index 3c9723609d19..ad1f23256747 100644
--- a/pkgs/development/python-modules/diffenator2/default.nix
+++ b/pkgs/development/python-modules/diffenator2/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "diffenator2";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "diffenator2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7c9/D3uiHysvB2XCjlgm5ll71efLDgcQARXyKeGt5D0=";
+    hash = "sha256-3+5FqZMvUStn/VfGL4Nr2R+WC7MedNQGM2Hnae07xmA=";
   };
 
   env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
