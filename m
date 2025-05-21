From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-api-python-client: 2.166.0 -> 2.169.0
Date: Wed, 21 May 2025 00:47:17 +0000
Message-ID: <409241.patch.01bec0aebd84@nixpkgs.nixlore.dev>
In-Reply-To: <409241@nixpkgs.nixlore.dev>
References: <409241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409241/commits/01bec0aebd843560d2418118670689b7c0f75059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/googleapis/google-api-python-client/releases/tag/v2.169.0

diff: https://github.com/googleapis/google-api-python-client/compare/v2.166.0...v2.169.0
(cherry picked from commit 4a652335e36584deb7a7d2d168e8644b0e99f743)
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
