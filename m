From: "Craft" <djcraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 16:02:55 +0000
Message-ID: <312468.patch.0e700c934c5c@nixpkgs.nixlore.dev>
In-Reply-To: <312468@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468/commits/0e700c934c5c866b9ca435606e51d78f9805dc28
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating greetd from 0.9.0 -> 0.10.0.
Updating cargoHash, in addition to version and sha256.
---
 pkgs/applications/display-managers/greetd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
index e26e304d98c6..6d8a5f2bda29 100644
--- a/pkgs/applications/display-managers/greetd/default.nix
+++ b/pkgs/applications/display-managers/greetd/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-QFxE5c4XDOBa3rKpUFur6xOG+5m0NSCOWo7960ZWEow=";
   };
 
-  cargoHash = "sha256-vn1ih4YXsltR1zdy7BzS3CSJO9Uewx/654lRTSkWV0k=";
+  cargoHash = "sha256-w7V5ZBFy5MIEQKOPPgsc7XnrXsF5rEDNzUKeLPPy4P4=";
 
   nativeBuildInputs = [
     scdoc
