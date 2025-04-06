From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.decora-wifi: 1.4 -> 1.5
Date: Sun, 06 Apr 2025 12:40:43 +0000
Message-ID: <396547.patch.79c9abe566cc@nixpkgs.nixlore.dev>
In-Reply-To: <396547@nixpkgs.nixlore.dev>
References: <396547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396547/commits/79c9abe566cc6da9d6937f0ea29a38d6a2f7b7a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/decora-wifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
index 1945c5a4a338..d4c3f3a8fccf 100644
--- a/pkgs/development/python-modules/decora-wifi/default.nix
+++ b/pkgs/development/python-modules/decora-wifi/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "decora_wifi";
-  version = "1.4";
+  version = "1.5";
   pyproject = true;
 
   #No tag in github, so fetchPypi is OK to use.
   src = fetchPypi {
     pname = "decora_wifi";
     inherit version;
-    hash = "sha256-BIQssxEpwCIyj5z0N2ev9cJr/y907g0Lb7h5iD9dApM=";
+    hash = "sha256-oWETtzZueNJC0lTWdLfk3SOuvnqrJ9wp5rOSPJxH3M4=";
   };
 
   build-system = [
