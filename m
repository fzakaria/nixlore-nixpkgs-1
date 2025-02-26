From: "Sumner Evans" <sumner.evans@automattic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper: 0.22.0 -> 0.25.1
Date: Wed, 26 Feb 2025 20:30:16 +0000
Message-ID: <385374.patch.fd628a8cfc18@nixpkgs.nixlore.dev>
In-Reply-To: <385374@nixpkgs.nixlore.dev>
References: <385374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385374/commits/fd628a8cfc1849562c9144c7ca328c9bf5bb5c53
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Automattic/harper/releases/tag/v0.23.0
https://github.com/Automattic/harper/releases/tag/v0.24.0
https://github.com/Automattic/harper/releases/tag/v0.25.0
https://github.com/Automattic/harper/releases/tag/v0.25.1

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/ha/harper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index 48f4bbe407bf..9b328fd7d951 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "harper";
-  version = "0.22.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "Automattic";
     repo = "harper";
     rev = "v${version}";
-    hash = "sha256-MwShWO1XXV2Ln70+w5KGPDChtnAOhsa2fENTNql3bo4=";
+    hash = "sha256-nH1DyWGJMYiisdS4YRw+kUIJLX4twB9ZJ7OWH+QLlIA=";
   };
 
   buildAndTestSubdir = "harper-ls";
   useFetchCargoVendor = true;
-  cargoHash = "sha256-+rtFGD/go5W+RCpE0+3Tkb2TbwzH8J2nl0/VkipSjI0=";
+  cargoHash = "sha256-C5+5cxsnyM6cZ724C2czuoCfmIE0nQJXCwYCjfW7sgE=";
 
   passthru.updateScript = nix-update-script { };
 
