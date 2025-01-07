From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.frelatage: relax numpy
Date: Tue, 07 Jan 2025 11:49:20 +0000
Message-ID: <371763.patch.1f8cedfb8d96@nixpkgs.nixlore.dev>
In-Reply-To: <371763@nixpkgs.nixlore.dev>
References: <371763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371763/commits/1f8cedfb8d9615076456d464358183cb81f2e5df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frelatage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/frelatage/default.nix b/pkgs/development/python-modules/frelatage/default.nix
index f3acdf33516b..be04e82e7aa6 100644
--- a/pkgs/development/python-modules/frelatage/default.nix
+++ b/pkgs/development/python-modules/frelatage/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     hash = "sha256-eHVqp6govBV9FvSQyaZuEEImHQRs/mbLaW86RCvtDbM=";
   };
 
+  pythonRelaxDeps = [ "numpy" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
