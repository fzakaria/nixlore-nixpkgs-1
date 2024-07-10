From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sploitscan: 0.10.1 -> 0.10.3
Date: Wed, 10 Jul 2024 21:02:14 +0000
Message-ID: <326183.patch.73080315fbe2@nixpkgs.nixlore.dev>
In-Reply-To: <326183@nixpkgs.nixlore.dev>
References: <326183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326183/commits/73080315fbe24de0a2036dac0fca588c8f069d4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xaitax/SploitScan/compare/refs/tags/v0.10.1...v0.10.3

Changelog: https://github.com/xaitax/SploitScan/releases/tag/v0.10.3
---
 pkgs/by-name/sp/sploitscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/sploitscan/package.nix b/pkgs/by-name/sp/sploitscan/package.nix
index aaf61456b922..1cac0714afc5 100644
--- a/pkgs/by-name/sp/sploitscan/package.nix
+++ b/pkgs/by-name/sp/sploitscan/package.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sploitscan";
-  version = "0.10.1";
+  version = "0.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xaitax";
     repo = "SploitScan";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UsCGmOjrfk5qsSsnWHEbS3boiC2RFb0Za++yBcCfdJY=";
+    hash = "sha256-86+qX0agtDsEGYaMpP4Rb6OTPZj4KJVDCP8bbiA6K9c=";
   };
 
   pythonRelaxDeps = [
