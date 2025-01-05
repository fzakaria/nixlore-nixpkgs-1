From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chatterino2: 2.5.1 -> 2.5.2
Date: Sun, 05 Jan 2025 16:42:03 +0000
Message-ID: <371181.patch.0c2c428391eb@nixpkgs.nixlore.dev>
In-Reply-To: <371181@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181/commits/0c2c428391ebf61fae127240a189440cc6e1280d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/Chatterino/chatterino2/releases/tag/v2.5.2>
<https://chatterino.com/changelog#2.5.2>
---
 pkgs/by-name/ch/chatterino2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index 127dbeecae8f..5cd7c73a6109 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -7,13 +7,13 @@
 
 (callPackage ./common.nix { }).overrideAttrs (finalAttrs: _: {
   pname = "chatterino2";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "Chatterino";
     repo = "chatterino2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c3Vhzes54xLjKV0Of7D1eFpQvIWJwcUBXvLT2p6VwBE=";
+    hash = "sha256-nrw4dQ7QjPPMbZXMC+p3VgUQKwc1ih6qS13D9+9oNuw=";
     fetchSubmodules = true;
   };
 
