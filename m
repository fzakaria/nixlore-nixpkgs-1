From: "John Letey" <john@noble.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: fmt
Date: Thu, 17 Oct 2024 07:36:33 +0000
Message-ID: <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
In-Reply-To: <349227@nixpkgs.nixlore.dev>
References: <349227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349227/commits/856308c3ba8ff0ce038c82d75197d7f1cc5076c1
X-GitHub-Login: johnletey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unclog/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unclog/package.nix b/pkgs/by-name/un/unclog/package.nix
index 99860beb1900..a149124414bc 100644
--- a/pkgs/by-name/un/unclog/package.nix
+++ b/pkgs/by-name/un/unclog/package.nix
@@ -22,9 +22,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ga1jCJiEzlsRMXijdrM25JI4DI1SQAGYKdTA3AHv52c=";
 
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
 
   meta = {
     description = "Unclog your changelog";
