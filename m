From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] watchman: 2025.02.03.00 -> 2025.02.10.00
Date: Thu, 20 Feb 2025 03:44:45 +0000
Message-ID: <383547.patch.5dcdb291ebc1@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/5dcdb291ebc1e49bce8ad146a401e3a891aca02c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/watchman/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/wa/watchman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 0e5309b26951..a46cc591d87f 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "watchman";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "watchman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fR5SOCRc77vtKUIRJvl7pgRjUPwakQCzGTvIF4Ye2/I=";
+    hash = "sha256-X9cUiMrUeuuJT+0gJa9cL2mpeSEWS/DkTx7eQu8u7oY=";
   };
 
   patches = [
