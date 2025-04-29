From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bangla: 0.0.2 -> 0.0.5
Date: Tue, 29 Apr 2025 17:16:46 +0000
Message-ID: <402863.patch.20e4efdfd3fe@nixpkgs.nixlore.dev>
In-Reply-To: <402863@nixpkgs.nixlore.dev>
References: <402863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402863/commits/20e4efdfd3feb69596600ceba361561366e2ac20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bangla/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bangla/default.nix b/pkgs/development/python-modules/bangla/default.nix
index c5b00393bada..46dcbbb43aba 100644
--- a/pkgs/development/python-modules/bangla/default.nix
+++ b/pkgs/development/python-modules/bangla/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "bangla";
-  version = "0.0.2";
+  version = "0.0.5";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F8j9UBMhZgB31atqebdGu6cfnkk573isDZp1171xXag=";
+    hash = "sha256-rX2/rUUf9g4otYMNX0LDPXSIDRbIE8xRl95NamHzRwQ=";
   };
 
   pythonImportsCheck = [ "bangla" ];
