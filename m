From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymsteams: 0.2.3 -> 0.2.4
Date: Mon, 06 Jan 2025 23:21:52 +0000
Message-ID: <371604.patch.5b7eea2de382@nixpkgs.nixlore.dev>
In-Reply-To: <371604@nixpkgs.nixlore.dev>
References: <371604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371604/commits/5b7eea2de382c1c3461425166df7eec2c92736a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rveachkc/pymsteams/compare/refs/tags/0.2.3...0.2.4

Changelog: https://github.com/rveachkc/pymsteams/releases/tag/0.2.4
---
 pkgs/development/python-modules/pymsteams/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymsteams/default.nix b/pkgs/development/python-modules/pymsteams/default.nix
index 3731449a86cc..7139081c06cc 100644
--- a/pkgs/development/python-modules/pymsteams/default.nix
+++ b/pkgs/development/python-modules/pymsteams/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pymsteams";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rveachkc";
     repo = "pymsteams";
     tag = version;
-    hash = "sha256-suPCAzjQp46+kKFiCtm65lxBbsn78Owq4dVmWCdhIpA=";
+    hash = "sha256-SXFJrhT/5Jf3OVUnVfayNk4BvQ2YFZ6SDTADDQOo3Go=";
   };
 
   build-system = [ setuptools ];
