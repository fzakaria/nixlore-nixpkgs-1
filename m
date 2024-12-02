From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flexget: 3.11.52 -> 3.11.58
Date: Mon, 02 Dec 2024 11:25:32 +0000
Message-ID: <361058.patch.1dcc97be5322@nixpkgs.nixlore.dev>
In-Reply-To: <361058@nixpkgs.nixlore.dev>
References: <361058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361058/commits/1dcc97be5322bda13d8dc2f72a6f2fd2809385fc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Flexget/Flexget/compare/refs/tags/v3.11.52...v3.11.58

Changelog: https://github.com/Flexget/Flexget/releases/tag/v3.11.58
---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 347cc48c1f18..f20e5f21d238 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -5,7 +5,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "flexget";
-  version = "3.11.52";
+  version = "3.11.58";
   pyproject = true;
 
   # Fetch from GitHub in order to use `requirements.in`
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "Flexget";
     repo = "Flexget";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Q7mMI0dpG4weLaYW2YgXd/8MtZ+MQLm3jdjOy9dEir0=";
+    hash = "sha256-xHXCzuH+QCTzRjTsiKCjzHjykOXQcPnCXtLQATmpslo=";
   };
 
   # relax dep constrains, keep environment constraints
