From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiojellyfin: 0.10.0 -> 0.10.1
Date: Fri, 30 Aug 2024 18:44:36 +0000
Message-ID: <338450.patch.6d0d8895a429@nixpkgs.nixlore.dev>
In-Reply-To: <338450@nixpkgs.nixlore.dev>
References: <338450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338450/commits/6d0d8895a429c147f6eb4d468f5f8fdad9236e1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jc2k/aiojellyfin/compare/v0.10.0...v0.10.1

Changelog: https://github.com/Jc2k/aiojellyfin/blob/v0.10.1/CHANGELOG.md
---
 pkgs/development/python-modules/aiojellyfin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiojellyfin/default.nix b/pkgs/development/python-modules/aiojellyfin/default.nix
index 886346f92bbe..ce19b6961097 100644
--- a/pkgs/development/python-modules/aiojellyfin/default.nix
+++ b/pkgs/development/python-modules/aiojellyfin/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "aiojellyfin";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "aiojellyfin";
     rev = "v${version}";
-    hash = "sha256-D4/DlhCeeI4CggW7KGauZ57fHY92JM/kZSUODyNVcNg=";
+    hash = "sha256-A+uvM1/7HntRMIdknfHr0TMGIjHk7BCwsZopXdVoEO8=";
   };
 
   build-system = [ setuptools ];
