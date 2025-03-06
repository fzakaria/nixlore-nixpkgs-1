From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault: 1.18.5 -> 1.19.0
Date: Thu, 06 Mar 2025 00:10:32 +0000
Message-ID: <387444.patch.7f9491b68401@nixpkgs.nixlore.dev>
In-Reply-To: <387444@nixpkgs.nixlore.dev>
References: <387444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387444/commits/7f9491b68401199d5b8cead65c3d728fc9098b1c
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/vault/compare/v1.18.5...v1.19.0

Changelog: https://github.com/hashicorp/vault/blob/v1.19.0/CHANGELOG.md
---
 pkgs/by-name/va/vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 52fd0905aa97..19705264dab4 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.18.5";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    hash = "sha256-ZpfUQJdwt7byRUs8sJRdVQABLYGqZVFPfaXwCdK2rR4=";
+    hash = "sha256-upIUKjFvGI8ndDDixgBKkv1vYr8gl8WpDtwbpkvkWmU=";
   };
 
-  vendorHash = "sha256-B3NsCykCBWpWSvWULyf7/3TNToYSciLI/CEVgVF2TKM=";
+  vendorHash = "sha256-xwx6wKBsZ+q4lIxFvxw+K55ARmAN92Xf6nwMLDvVipA=";
 
   proxyVendor = true;
 
