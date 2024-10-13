From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! Merge branch 'master' into ion-update
Date: Sun, 13 Oct 2024 14:43:21 +0000
Message-ID: <348280.patch.498bdc0a5b38@nixpkgs.nixlore.dev>
In-Reply-To: <348280@nixpkgs.nixlore.dev>
References: <348280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348280/commits/498bdc0a5b38758d84c85177101028f219f6bac6
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/ion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/ion/default.nix b/pkgs/shells/ion/default.nix
index fd8ca5f9cb08..afdc8edde82d 100644
--- a/pkgs/shells/ion/default.nix
+++ b/pkgs/shells/ion/default.nix
@@ -33,9 +33,9 @@ rustPlatform.buildRustPackage rec {
     # remove git revision from the build script to fix build
     ./build-script.patch
   ];
-  
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
+    # darwin.apple_sdk.frameworks.Security
   ];
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
