From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.voip-utils: 0.2.1 -> 0.2.2
Date: Mon, 30 Dec 2024 13:41:13 +0000
Message-ID: <369401.patch.178d2789689f@nixpkgs.nixlore.dev>
In-Reply-To: <369401@nixpkgs.nixlore.dev>
References: <369401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369401/commits/178d2789689fecf76ea11cf54ff15ef1998cb3de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/voip-utils/compare/refs/tags/v0.2.1...v0.2.2

Changelog: https://github.com/home-assistant-libs/voip-utils/blob/refs/tags/v0.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/voip-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
index 6cf7ebb9375d..6efe98de158c 100644
--- a/pkgs/development/python-modules/voip-utils/default.nix
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "voip-utils";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voip-utils";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ONvbkYP1hGMYOVZs5gvs/cr+Tde9gT3jloP6veqE/Ac=";
+    hash = "sha256-OlvZSVuoGQi0QEusl01nbw3oD75NfMsbpNOPQgWYu+c=";
   };
 
   postPatch = ''
