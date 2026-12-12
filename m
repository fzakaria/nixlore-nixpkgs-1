From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.20.1 -> 1.20.2
Date: Sat, 12 Dec 2026 13:12:02 +0000
Message-ID: <601338.patch.5c70fb7b0ce5@nixpkgs.nixlore.dev>
In-Reply-To: <601338@nixpkgs.nixlore.dev>
References: <601338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601338/commits/5c70fb7b0ce5392cf36b381a2747fa06754c26ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.20.1...v1.20.2

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.20.2
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 26a1524caa67..8b8b4350ae07 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.20.1";
+  version = "1.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EgpoeqEvBFZ4DaouancipPuCIVr9+kFvApzGYOMSP1c=";
+    hash = "sha256-T1YCbplO9LlU9HjYVyvGYSrWdEoSOOdz/nx7Go6KhRg=";
   };
 
   build-system = [ hatchling ];
