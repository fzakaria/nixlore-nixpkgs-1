From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luigi: 3.5.2 -> 3.6.0
Date: Mon, 09 Dec 2024 06:26:30 +0000
Message-ID: <363474.patch.39fc6d4b92d0@nixpkgs.nixlore.dev>
In-Reply-To: <363474@nixpkgs.nixlore.dev>
References: <363474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363474/commits/39fc6d4b92d0efdb994e62ba3d241dc389d31f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luigi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luigi/package.nix b/pkgs/by-name/lu/luigi/package.nix
index 158c8ff8242e..5c2af33bc37d 100644
--- a/pkgs/by-name/lu/luigi/package.nix
+++ b/pkgs/by-name/lu/luigi/package.nix
@@ -2,12 +2,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "luigi";
-  version = "3.5.2";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0AD+am6nfJN2Z0/oegRawAw/z36+hBRlWgZjCqnbURE=";
+    hash = "sha256-QbFIUCI8YZ2QBrMKzacz51a4g/x+YIFCBVdmRxkMluM=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
