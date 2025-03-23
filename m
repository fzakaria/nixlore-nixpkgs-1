From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.async-stagger: 0.4.0.post1 -> 0.4.1
Date: Sun, 23 Mar 2025 10:09:00 +0000
Message-ID: <392324.patch.4ed9143c79e9@nixpkgs.nixlore.dev>
In-Reply-To: <392324@nixpkgs.nixlore.dev>
References: <392324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392324/commits/4ed9143c79e93e14ba05284e8f7882e28d866968
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-stagger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-stagger/default.nix b/pkgs/development/python-modules/async-stagger/default.nix
index 3b54507ca084..ab3ec1da5e97 100644
--- a/pkgs/development/python-modules/async-stagger/default.nix
+++ b/pkgs/development/python-modules/async-stagger/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "async-stagger";
-  version = "0.4.0.post1";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "twisteroidambassador";
     repo = "async_stagger";
     tag = "v${version}";
-    hash = "sha256-uJohc3EsAKevqT0J+N0Cqop3xy0PCM5jsP6YYtx+HuQ=";
+    hash = "sha256-qLeTP5FWHho/CbXth3OQNW15Y8uibOh35KqskoIUTHQ=";
   };
 
   build-system = [ setuptools ];
