From: "TBWanderer" <125365236+TBWanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/cw/cwe-client-cli/package.nix
Date: Wed, 04 Sep 2024 21:20:38 +0000
Message-ID: <339629.patch.09c082cffeb5@nixpkgs.nixlore.dev>
In-Reply-To: <339629@nixpkgs.nixlore.dev>
References: <339629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339629/commits/09c082cffeb59716d5d88d69b19b40362e6421c8
X-GitHub-Login: TBWanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/cw/cwe-client-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
index 9cc2eb92fc0b..c18f78b26a6b 100644
--- a/pkgs/by-name/cw/cwe-client-cli/package.nix
+++ b/pkgs/by-name/cw/cwe-client-cli/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
     openssl_3
   ];
   cargoHash = "sha256-iQ8b5+VNU89RiO4t4rI9ULwFv6KS71oVycHT7BeF8jQ=";
-
+  doCheck = false; # no tests
   meta = {
     description = "Simple command line client for CWE";
     homepage = "https://github.com/NotBalds/cwe-client-cli";
