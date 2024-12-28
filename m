From: =?utf-8?q?Markus_Partheym=C3=BCller?= <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualboxKvm: 20240828 -> 20241220
Date: Sat, 28 Dec 2024 19:16:23 +0000
Message-ID: <368897.patch.8d858faec7bc@nixpkgs.nixlore.dev>
In-Reply-To: <368897@nixpkgs.nixlore.dev>
References: <368897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368897/commits/8d858faec7bcf6b643b3cf2ecbafc512443ea627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93884e946986776c2e3e7fa76fe9d9dd76123fb3)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index c5dc4f09fd2c..e734319a7a19 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -76,8 +76,8 @@ let
   virtualboxVersion = "7.1.4";
   virtualboxSha256 = "872e7a42b41f8558abbf887f1bdc7aac932bb88b2764d07cbce270cab57e3b5e";
 
-  kvmPatchVersion = "20240828";
-  kvmPatchHash = "sha256-g0esJbB1IGyLGZMLFJIY8ZYdHWuiM5IZtLMHZvCY6bs=";
+  kvmPatchVersion = "20241220";
+  kvmPatchHash = "sha256-SYyD79iN6Sp/Mxat+ml3fee9X1vFUFyrwHPnQNboc1c=";
 
   # The KVM build is not compatible to VirtualBox's kernel modules. So don't export
   # modsrc at all.
