From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-top: 1.1.1 -> 1.1.2
Date: Sun, 02 Mar 2025 20:51:19 +0000
Message-ID: <386468.patch.efcac5fdb2c6@nixpkgs.nixlore.dev>
In-Reply-To: <386468@nixpkgs.nixlore.dev>
References: <386468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386468/commits/efcac5fdb2c6bc0753a6ab4e88dfac34b0060990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da52e41e2eef41ab8e45d23596d9705f0d8f4347)
---
 pkgs/applications/virtualization/virt-top/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
index 1067427447ac..732aa7d11b08 100644
--- a/pkgs/applications/virtualization/virt-top/default.nix
+++ b/pkgs/applications/virtualization/virt-top/default.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation rec {
   pname = "virt-top";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchgit {
     url = "git://git.annexia.org/virt-top.git";
     rev = "v${version}";
-    hash = "sha256-IKIkqzx7YWki0L6D5WbwQiVWJfDFGdI2nsGgg212CcE=";
+    hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
   };
 
   strictDeps = true;
