From: "Jacob Koziej" <jacobkoziej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml-sort: 0.23.1 -> 0.24.2
Date: Tue, 19 Nov 2024 15:27:36 +0000
Message-ID: <357303.patch.1adaf376f2ec@nixpkgs.nixlore.dev>
In-Reply-To: <357303@nixpkgs.nixlore.dev>
References: <357303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357303/commits/1adaf376f2ecef9727d1637278ab5ede19723e27
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pappasam/toml-sort/releases/tag/v0.24.2
---
 pkgs/by-name/to/toml-sort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
index 322553045455..538fb0975130 100644
--- a/pkgs/by-name/to/toml-sort/package.nix
+++ b/pkgs/by-name/to/toml-sort/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.23.1";
+  version = "0.24.2";
 in
 python3Packages.buildPythonApplication {
   pname = "toml-sort";
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication {
     owner = "pappasam";
     repo = "toml-sort";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7V2WBZYAdsA4Tiy9/2UPOcThSNE3ZXM713j57KDCegk=";
+    hash = "sha256-PuTXG8RIN8Mui5J8DV0yxe94y6FNs4TgPyHjEhpcKqM=";
   };
 
   build-system = [ python3Packages.poetry-core ];
