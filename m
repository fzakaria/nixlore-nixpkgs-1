From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seagoat: 0.54.18 -> 1.0.6
Date: Sat, 31 May 2025 21:28:44 +0000
Message-ID: <412766.patch.e12409a3b236@nixpkgs.nixlore.dev>
In-Reply-To: <412766@nixpkgs.nixlore.dev>
References: <412766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412766/commits/e12409a3b2369958cc50fd88e99fd924a28006a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kantord/SeaGOAT/compare/refs/tags/v0.54.18...refs/tags/v1.0.6

Changelog: https://github.com/kantord/SeaGOAT/blob/v1.0.6/CHANGELOG.md
---
 pkgs/by-name/se/seagoat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
index 771f5ca58bb7..beb03f178b82 100644
--- a/pkgs/by-name/se/seagoat/package.nix
+++ b/pkgs/by-name/se/seagoat/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "seagoat";
-  version = "0.54.18";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kantord";
     repo = "SeaGOAT";
     tag = "v${version}";
-    hash = "sha256-vRaC6YrqejtRs8NHoTj6DB0CAYMSygRMDOTaJyk1BZc=";
+    hash = "sha256-7GUCWg82zBe5a4HV6t8NCuGR93KX2vMlvHA6fh9TPuE=";
   };
 
   build-system = [ python3Packages.poetry-core ];
