From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] protonvpn-gui: 4.4.4 -> 4.4.5
Date: Sun, 22 Sep 2024 08:58:23 +0000
Message-ID: <343676.patch.06e2b5a4e4dc@nixpkgs.nixlore.dev>
In-Reply-To: <343676@nixpkgs.nixlore.dev>
References: <343676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343676/commits/06e2b5a4e4dc7c753cbd66d0c33b42754d3c65c5
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the package to the latest version.

(cherry picked from commit 29ac10f4d976aac9baa54a086e1100ef87a45cb0)
---
 pkgs/applications/networking/protonvpn-gui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
index c60fe44d2457..3d6b96aabf89 100644
--- a/pkgs/applications/networking/protonvpn-gui/default.nix
+++ b/pkgs/applications/networking/protonvpn-gui/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonApplication rec {
   pname = "protonvpn-gui";
-  version = "4.4.4";
+  version = "4.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     rev = "refs/tags/v${version}";
-    hash = "sha256-e581FgXrk1cfjsl/UaG9M+3VBYXcV0mggeLeEW9s9KM=";
+    hash = "sha256-QEdW/XXf7eW6wZLbqZbaz369vwa0xw2dmSSaxJo4E+A=";
   };
 
   nativeBuildInputs = [
