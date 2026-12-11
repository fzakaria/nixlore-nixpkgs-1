From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.tencentcloud-sdk-python: 3.1.223 -> 3.1.225
Date: Fri, 11 Dec 2026 15:52:25 +0000
Message-ID: <600860.patch.21440c6a8650@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/21440c6a865015d005c4ff2d0d53d5c5736ef54d
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index ba55d9a7bdc1..d202434522b7 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.223";
+  version = "3.1.225";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-p40MOEqPnCSZLqE0k20BOVLUnJyS7n7R0NQjAZ+snX0=";
+    hash = "sha256-iZDi+OzHV9DguOL3so2SNLtfoIJdUCsJFY410CYK/Zs=";
   };
 
   build-system = [ setuptools ];
