From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.channels: 4.2.0 -> 4.2.2
Date: Sat, 17 May 2025 21:56:34 +0000
Message-ID: <408161.patch.5da49b8852e8@nixpkgs.nixlore.dev>
In-Reply-To: <408161@nixpkgs.nixlore.dev>
References: <408161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408161/commits/5da49b8852e84055d7c21248a9bf82a4320418e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django/channels/compare/refs/tags/4.2.0...refs/tags/4.2.2

Changelog: https://github.com/django/channels/blob/4.2.2/CHANGELOG.txt
---
 pkgs/development/python-modules/channels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/channels/default.nix b/pkgs/development/python-modules/channels/default.nix
index d0fa6b4596c3..ba785d7cc3bc 100644
--- a/pkgs/development/python-modules/channels/default.nix
+++ b/pkgs/development/python-modules/channels/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "channels";
-  version = "4.2.0";
+  version = "4.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = "channels";
     tag = version;
-    hash = "sha256-JkmS+QVF1MTdLID+c686Fd8L3kA+AIr7sLCaAoABh+s=";
+    hash = "sha256-Hx6ItDLt+QAy43SvyYVUY76Sva7+MYjcz0wJeXES/HQ=";
   };
 
   build-system = [ setuptools ];
