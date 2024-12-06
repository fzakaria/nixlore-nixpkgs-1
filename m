From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.2.0 -> 4.2.1
Date: Fri, 06 Dec 2024 22:08:03 +0000
Message-ID: <362586.patch.bc70bd6290b6@nixpkgs.nixlore.dev>
In-Reply-To: <362586@nixpkgs.nixlore.dev>
References: <362586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362586/commits/bc70bd6290b6128b47ef458938ea838b5343dabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index e47ca24064a2..b06a83dab70b 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.2.0";
+  version = "4.2.1";
   pyproject = true;
 
   disabled = isPyPy;
@@ -32,7 +32,7 @@ buildPythonApplication rec {
     owner = "nicolargo";
     repo = "glances";
     rev = "refs/tags/v${version}";
-    hash = "sha256-liyrMaqBgK7UZjWIKIgIFbskTGaWfyrK8L74DKmaDmY=";
+    hash = "sha256-8Jm6DE3B7OQkaNwX/KwXMNZHUyvPtln8mJYaD6yzJRM=";
   };
 
   build-system = [ setuptools ];
