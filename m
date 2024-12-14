From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.teslemetry-stream: 0.6.3 -> 0.6.5
Date: Sat, 14 Dec 2024 16:27:46 +0000
Message-ID: <365209.patch.42c4de771070@nixpkgs.nixlore.dev>
In-Reply-To: <365209@nixpkgs.nixlore.dev>
References: <365209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365209/commits/42c4de771070d0e36d16b205802b90c905b447bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/teslemetry-stream/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/teslemetry-stream/default.nix b/pkgs/development/python-modules/teslemetry-stream/default.nix
index f1c21d63c07f..f23c863b10f6 100644
--- a/pkgs/development/python-modules/teslemetry-stream/default.nix
+++ b/pkgs/development/python-modules/teslemetry-stream/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "teslemetry-stream";
-  version = "0.6.3";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-teslemetry-stream";
-    rev = "v${version}";
-    hash = "sha256-hKGYZYRfI4FikTPsf7Wy0gOA+dCiMdlpWtEb/Gn1y7s=";
+    tag = "v${version}";
+    hash = "sha256-4zoA+90eEG7EJBflXFbe2bvcireSgdgs752FLp11hqs=";
   };
 
   build-system = [ setuptools ];
