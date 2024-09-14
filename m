From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binary: 4.0 -> 5.0
Date: Sat, 14 Sep 2024 03:12:48 +0000
Message-ID: <341731.patch.9e83fb1a0e4b@nixpkgs.nixlore.dev>
In-Reply-To: <341731@nixpkgs.nixlore.dev>
References: <341731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341731/commits/9e83fb1a0e4b3f3c605c846c21981a6cc385806c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fizzyizzy05/binary/compare/refs/tags/4.0...5.0

Changelog: https://github.com/fizzyizzy05/binary/releases/tag/5.0
---
 pkgs/by-name/bi/binary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index 584458719c68..0f77b26c5c86 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "binary";
-  version = "4.0";
+  version = "5.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "fizzyizzy05";
     repo = "binary";
     rev = "refs/tags/${version}";
-    hash = "sha256-sIW20yHNPBeGSV9Rx7GMpuWpSkVgk5YMJoeYEq7Ag6s=";
+    hash = "sha256-T/gFXYcUJBN1NWMQaFco1bqqZTz3JHQpM8C2Y5yz7SI=";
   };
 
   nativeBuildInputs = [
