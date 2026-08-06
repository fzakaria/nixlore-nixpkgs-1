From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttkbootstrap: 2.0.1 -> 2.2.8
Date: Thu, 06 Aug 2026 21:36:46 +0000
Message-ID: <550000.patch.448480aaeb56@nixpkgs.nixlore.dev>
In-Reply-To: <550000@nixpkgs.nixlore.dev>
References: <550000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550000/commits/448480aaeb56f24d1cb0107e6375f8f1f0478a8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttkbootstrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttkbootstrap/default.nix b/pkgs/development/python-modules/ttkbootstrap/default.nix
index fdca04ac5d66..9321837db78d 100644
--- a/pkgs/development/python-modules/ttkbootstrap/default.nix
+++ b/pkgs/development/python-modules/ttkbootstrap/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ttkbootstrap";
-  version = "2.0.1";
+  version = "2.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "israel-dryer";
     repo = "ttkbootstrap";
     tag = "v${version}";
-    hash = "sha256-SzPD8Z6J9sy7f2eB/mItf329/Wh+sESmhxDJ7v3CP1c=";
+    hash = "sha256-gG+5kAnJsWLYIRKRWHjGilHesynFMhw6AZukZdCkBTE=";
   };
 
   build-system = [
