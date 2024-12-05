From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python312Packages.marimo: 0.9.14 -> 0.9.30
Date: Thu, 05 Dec 2024 14:28:27 +0000
Message-ID: <362093.patch.a378f0b736e3@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/a378f0b736e3d9ea11cf443ce353be70442e94f6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marimo-team/marimo/releases/tag/0.9.30
---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 3d135bd357f0..5c6d303e6113 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -30,13 +30,13 @@
 
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.9.14";
+  version = "0.9.30";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q3dnRuAS8B4cWvF04GGg5OOZtmAJPKa2fHwnoO2DXDs=";
+    hash = "sha256-M+/jH/kO1auWxM0pYZuDmW9pZVS7MrnFbS46+D0L4nE=";
   };
 
   build-system = [ hatchling ];
