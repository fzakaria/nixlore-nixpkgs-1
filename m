From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python312Packages.waymax: fix version
Date: Sat, 19 Apr 2025 17:02:08 +0000
Message-ID: <400125.patch.f55b0f10bc17@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/f55b0f10bc17be863b52069459ca12a90e54aaca
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waymax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index 9ece18dacaee..6fb36ddcf8b8 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage {
   pname = "waymax";
-  version = "0-unstable-2025-03-25";
+  version = "0-unstable-2024-03-23";
   pyproject = true;
 
   src = fetchFromGitHub {
