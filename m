From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oelint-adv: 9.14.1 -> 9.14.2
Date: Fri, 11 Dec 2026 16:16:51 +0000
Message-ID: <600892.patch.2e67b8ef3dfe@nixpkgs.nixlore.dev>
In-Reply-To: <600892@nixpkgs.nixlore.dev>
References: <600892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600892/commits/2e67b8ef3dfed51cc0d7c61bc3c07f162aa018cc
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index 233d49feecf8..c44d42842ef7 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.14.1";
+  version = "9.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-fwiQLyedgvht9GEDJRl5EHXhAE0yqI+TNfb0E05Mpgc=";
+    hash = "sha256-llheZpVu1vEkMWTAJgLfgdnkQzvuQ3LHrBRV7kRgcxE=";
   };
 
   postPatch = ''
