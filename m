From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.Tirex: 0.7.0 -> 0.7.1
Date: Wed, 20 Mar 2024 23:46:56 +0000
Message-ID: <297573.patch.07a8a152d766@nixpkgs.nixlore.dev>
In-Reply-To: <297573@nixpkgs.nixlore.dev>
References: <297573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297573/commits/07a8a152d766b2985e177e9da5f970c1300d4592
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstreetmap/tirex/compare/v0.7.0...v0.7.1
---
 pkgs/development/perl-modules/Tirex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/Tirex/default.nix b/pkgs/development/perl-modules/Tirex/default.nix
index c95f0a4c6355..655610e898f2 100644
--- a/pkgs/development/perl-modules/Tirex/default.nix
+++ b/pkgs/development/perl-modules/Tirex/default.nix
@@ -12,13 +12,13 @@
 
 buildPerlPackage rec {
   pname = "Tirex";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "tirex";
-    rev = "v${version}";
-    hash = "sha256-0QbPfCPBdNBbUiZ8Ppg2zao98+Ddl3l+yX6y1/J50rg=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-p2P19tifA/AvJatTzboyhtt7W1SwKJQzqpU4oDalfhU=";
   };
 
   patches = [
