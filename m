From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: 1.11.1 -> 1.11.2
Date: Tue, 30 Jul 2024 18:20:27 +0000
Message-ID: <331136.patch.2869392d5db2@nixpkgs.nixlore.dev>
In-Reply-To: <331136@nixpkgs.nixlore.dev>
References: <331136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331136/commits/2869392d5db23255ff3b4638bda4e0487379af52
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/packer/compare/v1.11.1...v1.11.2

Changelog: https://github.com/hashicorp/packer/blob/v1.11.2/CHANGELOG.md
---
 pkgs/by-name/pa/packer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/packer/package.nix b/pkgs/by-name/pa/packer/package.nix
index 50d56bf9ec9c..770171046ed1 100644
--- a/pkgs/by-name/pa/packer/package.nix
+++ b/pkgs/by-name/pa/packer/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "packer";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer";
     rev = "v${version}";
-    hash = "sha256-GjC8nc8gpYQ3v0IYJc6vz0809PD6kTWx/HE1UOhTYc0=";
+    hash = "sha256-xi5CWL+KQd9nZSd0EscdH+lfw+WLtteSxtEos0lCNcA=";
   };
 
   vendorHash = "sha256-Xmmc30W1ZfMc7YSQswyCjw1KyDA5qi8W+kZ1L7cM3cQ=";
