From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.inline-snapshot: 0.19.3 -> 0.20.5
Date: Fri, 07 Mar 2025 16:56:54 +0000
Message-ID: <387960.patch.690bce541452@nixpkgs.nixlore.dev>
In-Reply-To: <387960@nixpkgs.nixlore.dev>
References: <387960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387960/commits/690bce541452a35c1b997906822986036644bac8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/15r10nk/inline-snapshot/blob/0.20.5/CHANGELOG.md
---
 pkgs/development/python-modules/inline-snapshot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 84cf1fe0faf9..03f450d6dd10 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.19.3";
+  version = "0.20.5";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-bgzDjlcZOxS3OCv8xj7qKllaZcfJaxySXOu7OwY2EIQ=";
+    hash = "sha256-hIOavNdD2SaYuvG1rdlIkVRALjaJDfXkanrlF9TcPo0=";
   };
 
   build-system = [ hatchling ];
