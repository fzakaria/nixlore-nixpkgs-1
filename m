From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxmoxer: 2.2.0 -> 2.2.0-unstable-2025-02-18
Date: Fri, 09 May 2025 18:20:24 +0000
Message-ID: <405671.patch.1748920bc36e@nixpkgs.nixlore.dev>
In-Reply-To: <405671@nixpkgs.nixlore.dev>
References: <405671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405671/commits/1748920bc36e14cd494ca4edf7852b1692a04360
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proxmoxer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index 5ef1b6dc00f5..2b3abbe28352 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "proxmoxer";
-  version = "develop";
+  version = "2.2.0-unstable-2025-02-18";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
