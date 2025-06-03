From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.anthropic: 0.51.0 -> 0.52.2
Date: Tue, 03 Jun 2025 17:02:20 +0000
Message-ID: <413651.patch.b168f6ad5d46@nixpkgs.nixlore.dev>
In-Reply-To: <413651@nixpkgs.nixlore.dev>
References: <413651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413651/commits/b168f6ad5d46d1c39ea8b34ef80d4ac72a9f58ab
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.52.2

diff: https://github.com/anthropics/anthropic-sdk-python/compare/v0.51.0...v0.52.2
---
 pkgs/development/python-modules/anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 2bbe891870ef..de7f25e359e7 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.51.0";
+  version = "0.52.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-gD3qZpPKtKZtuoGqnKVgFp0gCxpL0Aq5NGFCMk+z3cQ=";
+    hash = "sha256-vCIS2NDsScKESfYFHDTSRLb9ZhUsrEPHyfuubrbc+44=";
   };
 
   postPatch = ''
