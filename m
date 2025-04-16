From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.62.2 -> 2.62.3
Date: Wed, 16 Apr 2025 08:06:59 +0000
Message-ID: <399110.patch.6dcb23b52350@nixpkgs.nixlore.dev>
In-Reply-To: <399110@nixpkgs.nixlore.dev>
References: <399110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399110/commits/6dcb23b523504fb79f3340b7f92d3d1b86ec9526
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c40fa1e16345294584a74a4c0baeef180016e7e8)
---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index fa7c5c7ddb1e..821759ad8413 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -8,7 +8,7 @@
   gdk-pixbuf,
 }:
 let
-  version = "2.62.2";
+  version = "2.62.3";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-7YFObKV4vXiTWgCfek7k4yVq7IG3JMtaB36Jhu7rGjk=";
+    hash = "sha256-PqiwZwok7Mv1M4txU3D5MZYu8WxDCetLmvTqZ30rypY=";
   };
 
   build-system = [ python3Packages.setuptools ];
