From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.exiv2: 0.16.3 -> 0.17.0
Date: Sat, 03 Aug 2024 02:44:51 +0000
Message-ID: <331893.patch.4cd0a71e02ec@nixpkgs.nixlore.dev>
In-Reply-To: <331893@nixpkgs.nixlore.dev>
References: <331893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331893/commits/4cd0a71e02eca78e0f1e04809a960e4340ff6753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exiv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
index 01869fb29248..f86eef234c58 100644
--- a/pkgs/development/python-modules/exiv2/default.nix
+++ b/pkgs/development/python-modules/exiv2/default.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonPackage rec {
   pname = "exiv2";
-  version = "0.16.3";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jim-easterbrook";
     repo = "python-exiv2";
     rev = "refs/tags/${version}";
-    hash = "sha256-DX0pg80fOSkWqrIvcye0btZGglnizzM9ZEuVEpnEJKQ=";
+    hash = "sha256-nPSspQPq0y2Vg2S+iwQ1E+TdaOJ9aJN3eeXRrcDzdsM=";
   };
 
   build-system = with python3Packages; [
