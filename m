From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: 9.1 -> 9.2
Date: Mon, 13 Jan 2025 14:06:58 +0000
Message-ID: <373458.patch.bf9f5625f557@nixpkgs.nixlore.dev>
In-Reply-To: <373458@nixpkgs.nixlore.dev>
References: <373458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373458/commits/bf9f5625f557af9fa1134e5dfc12fc71f77e14f5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PrismLauncher/PrismLauncher/releases/tag/9.2

Diff: https://github.com/PrismLauncher/PrismLauncher/compare/9.1...9.2
(cherry picked from commit c07ae1a2e775656974c69a8c857d3b1d27f8ece0)
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index dffc73ff16d6..7e1a8db9b9a4 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -35,13 +35,13 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prismlauncher-unwrapped";
-  version = "9.1";
+  version = "9.2";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-LVrWFBsI4+BOY5hlevfzqfRXQM6AFd5bMnXbBqTrxzA=";
+    tag = finalAttrs.version;
+    hash = "sha256-0KDhX8mfh11pyYQS/lB6qlUvRSOcYEbQKgsdQVA+Q3U=";
   };
 
   postUnpack = ''
