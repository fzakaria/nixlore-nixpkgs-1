From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.treescope: 0.1.5 -> 0.1.6
Date: Thu, 21 Nov 2024 23:50:29 +0000
Message-ID: <358026.patch.b15871202565@nixpkgs.nixlore.dev>
In-Reply-To: <358026@nixpkgs.nixlore.dev>
References: <358026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358026/commits/b158712025651ecedd87bd161a07ce0d02492094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/treescope/compare/refs/tags/v0.1.5...v0.1.6

Changelog: https://github.com/google-deepmind/treescope/releases/tag/v0.1.6
---
 pkgs/development/python-modules/treescope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
index c27e95cdff38..48af7dc2c553 100644
--- a/pkgs/development/python-modules/treescope/default.nix
+++ b/pkgs/development/python-modules/treescope/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "treescope";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "treescope";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+Hm60O9tEXIiE0av1O0BsOdMln4e1s7ijb3WNiQ74jE=";
+    hash = "sha256-QlCKdsQk9VzRNnQKqWUIt6drocx++Aq34cMmZTw0UZw=";
   };
 
   build-system = [ flit-core ];
