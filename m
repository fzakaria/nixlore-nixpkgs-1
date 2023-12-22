From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.janestreet: use 0.16.0 tag rather than 0.16 branch
Date: Fri, 22 Dec 2023 10:35:20 +0000
Message-ID: <276023.patch.a0a6fd1fd631@nixpkgs.nixlore.dev>
In-Reply-To: <276023@nixpkgs.nixlore.dev>
References: <276023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276023/commits/a0a6fd1fd631e30bb43ff5e193d4ee90a6e60e55
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, we will run into hash mismatches due to the 0.16 branch
updating to 0.16.1, etc.

(cherry picked from commit 05bed2a65ed67533ff3658c36ade585809b02a81)
---
 pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
index 061fed447466..c1b2ed2a9139 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildDunePackage, defaultVersion ? "0.16" }:
+{ lib, fetchFromGitHub, buildDunePackage, defaultVersion ? "0.16.0" }:
 
 { pname
 , version ? defaultVersion
