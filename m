From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jwcrypto: 1.6.1 -> 1.6.3
Date: Tue, 01 Dec 2026 17:48:07 +0000
Message-ID: <596201.patch.93c42c2e8f42@nixpkgs.nixlore.dev>
In-Reply-To: <596201@nixpkgs.nixlore.dev>
References: <596201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596201/commits/93c42c2e8f42a0cf31c2baad1eddc2062de2e308
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jwcrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jwcrypto/default.nix b/pkgs/development/python-modules/jwcrypto/default.nix
index 9a7ed0821f6b..352451a59509 100644
--- a/pkgs/development/python-modules/jwcrypto/default.nix
+++ b/pkgs/development/python-modules/jwcrypto/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jwcrypto";
-  version = "1.6.1";
+  version = "1.6.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-oeFXDaXC412803XsHSiRok3o6zXuLB/o6Rl477cs/pA=";
+    hash = "sha256-oefGv//EDFfimUJxg07tG6hxhLHCEaHIF6KOzIiw9Wk=";
   };
 
   build-system = [ hatchling ];
