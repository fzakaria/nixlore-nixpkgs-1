From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.niaarm: disable auto update
Date: Thu, 13 Feb 2025 14:48:57 +0000
Message-ID: <381782.patch.0e93529ebef5@nixpkgs.nixlore.dev>
In-Reply-To: <381782@nixpkgs.nixlore.dev>
References: <381782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381782/commits/0e93529ebef5aec3e657dae410c3734a0468d0c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaarm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index aad12dbe3309..040c37f529e9 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -23,6 +23,7 @@
 
 buildPythonPackage rec {
   pname = "niaarm";
+  # nixpkgs-update: no auto update
   version = "0.4.1";
   pyproject = true;
 
