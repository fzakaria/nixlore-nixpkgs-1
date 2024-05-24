From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeberg-cli: fix darwin build
Date: Fri, 24 May 2024 18:01:07 +0000
Message-ID: <314342.patch.f6e7ee7a93bb@nixpkgs.nixlore.dev>
In-Reply-To: <314342@nixpkgs.nixlore.dev>
References: <314342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314342/commits/f6e7ee7a93bba65ae843f55bf33eb69372b21c3c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2198797b30b3d251d37a2d12c44f5e6c61dd4418)
---
 pkgs/by-name/co/codeberg-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/codeberg-cli/package.nix b/pkgs/by-name/co/codeberg-cli/package.nix
index 074d7bc2c8eb..d058e72b4e80 100644
--- a/pkgs/by-name/co/codeberg-cli/package.nix
+++ b/pkgs/by-name/co/codeberg-cli/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage rec {
       [
         d.CoreServices
         d.Security
+        d.SystemConfiguration
       ]
     );
 
