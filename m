From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-api-python-client: 2.166.0 -> 2.169.0
Date: Tue, 20 May 2025 21:59:28 +0000
Message-ID: <409209.patch.4c7ef530c7a3@nixpkgs.nixlore.dev>
In-Reply-To: <409209@nixpkgs.nixlore.dev>
References: <409209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409209/commits/4c7ef530c7a3156288660863ca7a82bcf1a7754f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/googleapis/google-api-python-client/releases/tag/v2.169.0

diff: https://github.com/googleapis/google-api-python-client/compare/v2.166.0...v2.169.0
---
 .../python-modules/google-api-python-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index ca76c3d24eda..b221c828a4db 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "google-api-python-client";
-  version = "2.166.0";
+  version = "2.169.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-api-python-client";
     tag = "v${version}";
-    hash = "sha256-gJ5YG3Zse3X3BIzCnvWW4Uwokwh79NRvcYJd2TRb0s4=";
+    hash = "sha256-X5DGryYxbuWb3pcbkVENXljti5HAlg1Vv+9ObkaiROs=";
   };
 
   build-system = [ setuptools ];
