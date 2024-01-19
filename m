From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3altlayout: 0.3 -> 1.1.5
Date: Fri, 19 Jan 2024 05:05:19 +0000
Message-ID: <281959.patch.8666041fadbb@nixpkgs.nixlore.dev>
In-Reply-To: <281959@nixpkgs.nixlore.dev>
References: <281959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281959/commits/8666041fadbb935900deee164fd2a287c0771c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3altlayout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3altlayout/package.nix b/pkgs/by-name/i3/i3altlayout/package.nix
index ef080a0da547..5eeca6221a8e 100644
--- a/pkgs/by-name/i3/i3altlayout/package.nix
+++ b/pkgs/by-name/i3/i3altlayout/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "i3altlayout";
-  version = "0.3";
+  version = "1.1.5";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DhOYeSCxKthr2fEMGMBXjUYeCJjj6AV4d05So4eDF8A=";
+    hash = "sha256-LB5EdVaTB2Z6L6z9REk6QTL22qlKDPoa+OEWksUs8gc=";
   };
 
   build-system = with python3Packages; [
