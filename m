From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.rachiopy: 1.0.3 -> 1.1.0
Date: Wed, 03 Jan 2024 21:42:44 +0000
Message-ID: <278580.patch.13703174c62b@nixpkgs.nixlore.dev>
In-Reply-To: <278580@nixpkgs.nixlore.dev>
References: <278580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278580/commits/13703174c62b7fe4d8896aa9d813f755c1691491
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rfverbruggen/rachiopy/compare/1.0.3...1.1.0
---
 pkgs/development/python-modules/rachiopy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rachiopy/default.nix b/pkgs/development/python-modules/rachiopy/default.nix
index 83a0ef3146d5..49a83ae4f576 100644
--- a/pkgs/development/python-modules/rachiopy/default.nix
+++ b/pkgs/development/python-modules/rachiopy/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "rachiopy";
-  version = "1.0.3";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rfverbruggen";
     repo = pname;
     rev = version;
-    sha256 = "1d5v9qc7ymzns3ivc5fzwxnxz9sjkhklh57cw05va95mpk5kdskc";
+    sha256 = "sha256-PsdEXNy8vUxba/C00ARhLTQU9gMlChy9XdU20r+Maus=";
   };
 
   propagatedBuildInputs = [ requests ];
