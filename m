From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unl0kr: 2.0.0 -> 2.0.3
Date: Sun, 24 Dec 2023 20:48:21 +0000
Message-ID: <276539.patch.1d69c43e1c65@nixpkgs.nixlore.dev>
In-Reply-To: <276539@nixpkgs.nixlore.dev>
References: <276539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276539/commits/1d69c43e1c6562e190b89902162ba8695efc5e2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unl0kr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
index fa72e2af5c18..253f6d1ec13a 100644
--- a/pkgs/by-name/un/unl0kr/package.nix
+++ b/pkgs/by-name/un/unl0kr/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unl0kr";
-  version = "2.0.0";
+  version = "2.0.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "unl0kr";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-KPP4Ol1GCAWqdQYlNtKQD/jx8A/xuHdvKjcocPMqWa0=";
+    hash = "sha256-Q7Omunv7stL9zKDrdDRGc2wrh0wNUdrroAAwk/RPXfE=";
   };
 
   nativeBuildInputs = [
