From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-socketio: 5.12.1 -> 5.13.0
Date: Fri, 17 Jan 2025 22:31:43 +0000
Message-ID: <374658.patch.c4a36bd2572e@nixpkgs.nixlore.dev>
In-Reply-To: <374658@nixpkgs.nixlore.dev>
References: <374658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374658/commits/c4a36bd2572eac1c55a631ac4fd2c896e99de331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 506e31492cc6..3ac7d7a73488 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "python-socketio";
-  version = "5.12.1";
+  version = "5.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-socketio";
     tag = "v${version}";
-    hash = "sha256-oIlPPddp9zr3oK/2zXYyuzbhL8nAs1k2DVIumvODimQ=";
+    hash = "sha256-iOipxGALYOXLvUwn6OSjLCMZoUl7u4S5eCktUgcs/X0=";
   };
 
   build-system = [ setuptools ];
