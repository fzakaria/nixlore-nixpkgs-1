From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.3.0.8 -> 4.3.1
Date: Mon, 24 Mar 2025 15:38:58 +0000
Message-ID: <392744.patch.2ce12b1d2b02@nixpkgs.nixlore.dev>
In-Reply-To: <392744@nixpkgs.nixlore.dev>
References: <392744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392744/commits/2ce12b1d2b0261e32f9dae9fb923f9136f912dc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 46e71afc1db6..997d2cc38e10 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.3.0.8";
+  version = "4.3.1";
   pyproject = true;
 
   disabled = isPyPy || pythonOlder "3.9";
@@ -36,7 +36,7 @@ buildPythonApplication rec {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${version}";
-    hash = "sha256-BLOGsqeVrMZf2fLRqu1BIopWxgQF/z9KgsQopFfvdvo=";
+    hash = "sha256-KaH2dV9bOtBZkfbIGIgQS8vL39XwSyatSjclcXpeVGM=";
   };
 
   build-system = [ setuptools ];
