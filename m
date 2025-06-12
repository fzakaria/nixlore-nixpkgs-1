From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.psd-tools: Disable Python older 3.9
Date: Thu, 12 Jun 2025 19:26:43 +0000
Message-ID: <416227.patch.778cd56e8d35@nixpkgs.nixlore.dev>
In-Reply-To: <416227@nixpkgs.nixlore.dev>
References: <416227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416227/commits/778cd56e8d35b45784091a0533c7e6881192894c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psd-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index ebd19c6b25b3..e7eaad48ea87 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   version = "1.10.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "psd-tools";
