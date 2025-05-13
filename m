From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2024-09-25 -> 0-unstable-2025-04-28
Date: Tue, 13 May 2025 19:39:53 +0000
Message-ID: <406837.patch.6d18d5b0f78b@nixpkgs.nixlore.dev>
In-Reply-To: <406837@nixpkgs.nixlore.dev>
References: <406837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406837/commits/6d18d5b0f78b5f33a65d773afd44e554c3ba2af2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index ddcba7fbccd3..de1b864ebf74 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2024-09-25";
+  version = "0-unstable-2025-04-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "8a60f1599ce86c4b3eacb5d01c3f17162bab67d3";
-    hash = "sha256-YBiDOnt2B7I/AcEfFgGrdzN/tNz/tQO0cv9N4PupPCE=";
+    rev = "ae4a0ce2989fcbadfe211d5e33f8750681fbc6ef";
+    hash = "sha256-hfyDT9F5uLcn3Xo45/8Umiiuc86OxcfMPY1dUCHtRYU=";
   };
 
   postPatch = ''
