From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_24: 2.24.12 -> 2.24.13
Date: Thu, 27 Mar 2025 22:20:31 +0000
Message-ID: <393844.patch.c71e7a33b3ef@nixpkgs.nixlore.dev>
In-Reply-To: <393844@nixpkgs.nixlore.dev>
References: <393844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393844/commits/c71e7a33b3ef6c5daa4fb22e7f0eac035f2db75f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version was tagged without much ceremony a few days ago.
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 62a27705aeda..8fab66bb2aea 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -238,8 +238,8 @@ lib.makeExtensible (
           };
 
       nix_2_24 = common {
-        version = "2.24.12";
-        hash = "sha256-lPiheE0D146tstoUInOUf1451stezrd8j6H6w7+RCv8=";
+        version = "2.24.13";
+        hash = "sha256-lUsK8lAwaaTEM+KFML/6sYwaVAiSf70g1EfSDJNNrU0=";
         self_attribute_name = "nix_2_24";
       };
 
