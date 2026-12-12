From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sigma-cli: 4.1.2 -> 4.1.2
Date: Sat, 12 Dec 2026 12:52:18 +0000
Message-ID: <601329.patch.07391586a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <601329@nixpkgs.nixlore.dev>
References: <601329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601329/commits/07391586a0a95452fded7c6b15a7472d163ad38a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/sigma-cli/releases/tag/v4.1.2
---
 pkgs/by-name/si/sigma-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigma-cli/package.nix b/pkgs/by-name/si/sigma-cli/package.nix
index 6640fc8f64a5..4ddd82ba5b43 100644
--- a/pkgs/by-name/si/sigma-cli/package.nix
+++ b/pkgs/by-name/si/sigma-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sigma-cli";
-  version = "4.0.1";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "sigma-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vzynkLHgBiKC6hFBd8XMGypXTu3OsBZHM0/cvnwT34M=";
+    hash = "sha256-+/pNhgiN5F4JYAcoeyGATxq7A8nEunLpTyRavuNSGwA=";
   };
 
   pythonRelaxDeps = [ "click" ];
