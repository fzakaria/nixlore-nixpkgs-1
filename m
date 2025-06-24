From: "Pascal Dietrich" <pascal.1.dietrich@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauno-monitor: 0.2.0 -> 0.2.1
Date: Tue, 24 Jun 2025 04:48:48 +0000
Message-ID: <419450.patch.f3f16eaaaf04@nixpkgs.nixlore.dev>
In-Reply-To: <419450@nixpkgs.nixlore.dev>
References: <419450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419450/commits/f3f16eaaaf04cc57d1ac925037512dd830148092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e71204f2ccd0ef91acd103d6c4a76b8697cd019)
---
 pkgs/by-name/ta/tauno-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
index 709db657b9c8..0c165057e334 100644
--- a/pkgs/by-name/ta/tauno-monitor/package.nix
+++ b/pkgs/by-name/ta/tauno-monitor/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "tauno-monitor";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "taunoe";
     repo = "tauno-monitor";
     tag = "v${version}";
-    hash = "sha256-144kRMhZUwgn3BRy6c0A5Fwh1Yisuf7H2s/0ChpIKVI=";
+    hash = "sha256-WsBov5ftt0lXw3fC04EGAFj1imDaPAmKvWDC5a1y9+k=";
   };
 
   nativeBuildInputs = [
