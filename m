From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python312Packages.goslide-api: 0.7.3 -> 0.7.4
Date: Wed, 15 Jan 2025 21:18:24 +0000
Message-ID: <374142.patch.986d780f6bc8@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/986d780f6bc8573450db39cf579121242317626c
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/goslide-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/goslide-api/default.nix b/pkgs/development/python-modules/goslide-api/default.nix
index 20972a657562..008eb0ea3ab5 100644
--- a/pkgs/development/python-modules/goslide-api/default.nix
+++ b/pkgs/development/python-modules/goslide-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "goslide-api";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ualex73";
     repo = "goslide-api";
     tag = version;
-    hash = "sha256-s8MtOBNieg0o8U6pkf0e/EF8GtVkb7BgQBP6n/xmKJk=";
+    hash = "sha256-Z3+GijoI+351zV7IpLSBQu6LE2OhhXho4ygNMVbg2xs=";
   };
 
   build-system = [ setuptools ];
