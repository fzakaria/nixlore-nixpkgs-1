From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yara: 4.5.1 -> 4.5.2
Date: Sun, 26 May 2024 05:18:59 +0000
Message-ID: <314760.patch.93f1f04a9757@nixpkgs.nixlore.dev>
In-Reply-To: <314760@nixpkgs.nixlore.dev>
References: <314760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314760/commits/93f1f04a9757085f94eb39a502c419b201017b02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/yara/compare/refs/tags/v4.5.1...v4.5.2

Changelog: https://github.com/VirusTotal/yara/releases/tag/v4.5.2
---
 pkgs/tools/security/yara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
index efb3d022baf3..bf38cf9048bb 100644
--- a/pkgs/tools/security/yara/default.nix
+++ b/pkgs/tools/security/yara/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yara";
-  version = "4.5.1";
+  version = "4.5.2";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JIpRsCUz6ibzL9TC0FyGydgpZy40yDxUvaCWTAeSDq0=";
+    hash = "sha256-ryRbLXnhC7nAxtlhr4bARxmNdtPhpvGKwlOiYPYPXOE=";
   };
 
   nativeBuildInputs = [
