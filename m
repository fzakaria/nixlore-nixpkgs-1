From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions.nix_2_24: 2.24.12 -> 2.24.13
Date: Fri, 28 Mar 2025 01:20:49 +0000
Message-ID: <393880.patch.c1cba1e3e068@nixpkgs.nixlore.dev>
In-Reply-To: <393880@nixpkgs.nixlore.dev>
References: <393880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393880/commits/c1cba1e3e0683ed7d379cf24ecf6419ddcfe1884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix/compare/2.24.12...2.24.13
(cherry picked from commit eb142334cccd611b6444ac113ef74760dd1b2c0e)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index f00a78ba6615..4c9ffc6a0f14 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -291,8 +291,8 @@ lib.makeExtensible (
       };
 
       nix_2_24 = common {
-        version = "2.24.12";
-        hash = "sha256-lPiheE0D146tstoUInOUf1451stezrd8j6H6w7+RCv8=";
+        version = "2.24.13";
+        hash = "sha256-lUsK8lAwaaTEM+KFML/6sYwaVAiSf70g1EfSDJNNrU0=";
         self_attribute_name = "nix_2_24";
       };
 
