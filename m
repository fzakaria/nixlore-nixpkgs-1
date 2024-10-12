From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yutto: 2.0.0-beta.43 -> 2.0.0-rc.4
Date: Sat, 12 Oct 2024 15:47:39 +0000
Message-ID: <348106.patch.266d4c22f778@nixpkgs.nixlore.dev>
In-Reply-To: <348106@nixpkgs.nixlore.dev>
References: <348106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348106/commits/266d4c22f778e3a973cbeb7040205b99ee37905d
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yutto/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
index 2ce2c6042f2c..8c08f19adf4f 100644
--- a/pkgs/by-name/yu/yutto/package.nix
+++ b/pkgs/by-name/yu/yutto/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yutto";
-  version = "2.0.0-beta.43";
+  version = "2.0.0-rc.4";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.9";
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
     owner = "yutto-dev";
     repo = "yutto";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ND3uE4vsFa7gPr1E2UfiebExsrj+ELN0+hqnxxOQu8Y=";
+    hash = "sha256-QP3sbZANsyYeZmLZSwQz6E1eysCVojRYHu/z9Szdb6U=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
       dict2xml
       colorama
       typing-extensions
+      pydantic
     ]
     ++ (with httpx.optional-dependencies; http2 ++ socks);
 
