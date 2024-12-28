From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.2.1 -> 4.3.0
Date: Sat, 28 Dec 2024 11:21:03 +0000
Message-ID: <368794.patch.82a6a9d834d4@nixpkgs.nixlore.dev>
In-Reply-To: <368794@nixpkgs.nixlore.dev>
References: <368794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368794/commits/82a6a9d834d40ba7e515e54d5ce9d2d93e175ef1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 3085d9920bf9..3c8193f81c3a 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.2.1";
+  version = "4.3.0";
   pyproject = true;
 
   disabled = isPyPy;
@@ -32,7 +32,7 @@ buildPythonApplication rec {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${version}";
-    hash = "sha256-8Jm6DE3B7OQkaNwX/KwXMNZHUyvPtln8mJYaD6yzJRM=";
+    hash = "sha256-4XwHOUK741E6jostbeXQ43Kw+Cdf211oVjSm5J3TWew=";
   };
 
   build-system = [ setuptools ];
