From: "skorpy" <skorpy@frankfurt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texstudio: 4.6.3 -> 4.7.1
Date: Thu, 07 Dec 2023 22:47:46 +0000
Message-ID: <272783.patch.3db76b1a0fc0@nixpkgs.nixlore.dev>
In-Reply-To: <272783@nixpkgs.nixlore.dev>
References: <272783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272783/commits/3db76b1a0fc0cc98b49b3e6089969db4f647981d
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: skorpy <skorpy@frankfurt.ccc.de>
---
 pkgs/applications/editors/texstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 0451c067c16c..fc456f65bab1 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texstudio";
-  version = "4.6.3";
+  version = "4.7.1";
 
   src = fetchFromGitHub {
     owner = "texstudio-org";
     repo = "texstudio";
     rev = finalAttrs.version;
-    hash = "sha256-L8N7T7FFfjT801HxbQiiC0ewW7vde4S0RVmNT2CWiWY=";
+    hash = "sha256-Qpt1CiQ+vG7uT8rpuWgYdjug2iigXQDKHIhrquSny6I=";
   };
 
   nativeBuildInputs = [
