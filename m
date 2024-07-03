From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clash-verge-rev: 1.7.3 -> 1.7.5
Date: Wed, 03 Jul 2024 06:44:16 +0000
Message-ID: <324244.patch.2cb9c4d94c3b@nixpkgs.nixlore.dev>
In-Reply-To: <324244@nixpkgs.nixlore.dev>
References: <324244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324244/commits/2cb9c4d94c3be5a5992524225bdbb8fa47037cb6
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/clash-verge-rev/clash-verge-rev/compare/v1.7.3...v1.7.5
---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index e74aecb704c4..5474d3602866 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clash-verge-rev";
-  version = "1.7.3";
+  version = "1.7.5";
 
   src = fetchurl {
     url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${finalAttrs.version}/clash-verge_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-fFEQ3CS+BeeRFvjS5/SLP8KQCipkpDGH5my11YmgJdo=";
+    hash = "sha256-pVEP+A4W6xLShFXuXPA6P+HZT8Hqkj/HRW2LaOOBI6U=";
   };
 
   nativeBuildInputs = [
