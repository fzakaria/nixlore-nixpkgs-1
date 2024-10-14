From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ko/kontroll/package.nix
Date: Mon, 14 Oct 2024 11:48:28 +0000
Message-ID: <348518.patch.258d9feec6ea@nixpkgs.nixlore.dev>
In-Reply-To: <348518@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518/commits/258d9feec6eac15a87560019d31742cfc2f85054
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ko/kontroll/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
index 6f15ab8309a4..34971b4b26c8 100644
--- a/pkgs/by-name/ko/kontroll/package.nix
+++ b/pkgs/by-name/ko/kontroll/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # Needed for compiling the examples
-  checkInputs = lib.optionals stdenv.isDarwin (
+  checkInputs = lib.optionals stdenv.hostPlatform.isDarwin (
     with darwin.apple_sdk.frameworks;
     [
       Foundation
