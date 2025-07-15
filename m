From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ploomber-core: 0.2.25 -> 0.2.26
Date: Tue, 15 Jul 2025 18:47:55 +0000
Message-ID: <425536.patch.f1c0004f222a@nixpkgs.nixlore.dev>
In-Reply-To: <425536@nixpkgs.nixlore.dev>
References: <425536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425536/commits/f1c0004f222a5cb5644a65e06c38ef3d051d5696
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ploomber/core/releases/tag/0.2.26


https://github.com/ploomber/core/releases/tag/0.2.26
---
 pkgs/development/python-modules/ploomber-core/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ploomber-core/default.nix b/pkgs/development/python-modules/ploomber-core/default.nix
index 9c7d8f377cc0..a9fab10302e1 100644
--- a/pkgs/development/python-modules/ploomber-core/default.nix
+++ b/pkgs/development/python-modules/ploomber-core/default.nix
@@ -6,18 +6,19 @@
   pyyaml,
   posthog,
   pytestCheckHook,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "ploomber-core";
-  version = "0.2.25";
+  version = "0.2.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ploomber";
     repo = "core";
     tag = version;
-    hash = "sha256-QUEnWFhf42ppoXoz3H/2SHtoPZOi6lbopsrbmEAk+1U=";
+    hash = "sha256-4lAsO+igyb/JXmZsgDgUUrgw3EyhdrliD9LlQqxhBMM=";
   };
 
   build-system = [ setuptools ];
@@ -25,6 +26,7 @@ buildPythonPackage rec {
   dependencies = [
     pyyaml
     posthog
+    typing-extensions
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
