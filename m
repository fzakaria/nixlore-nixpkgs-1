From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Update pkgs/by-name/ma/maturin/package.nix
Date: Thu, 12 Dec 2024 08:39:41 +0000
Message-ID: <364509.patch.84ac56d8abfe@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/84ac56d8abfee29212fd00e1dbbb14583e17ffce
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/ma/maturin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 43512ea1b91e..b601e897ef4b 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
 
 
-  buildInputs = [python3] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [ python3 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
     libiconv
   ];
