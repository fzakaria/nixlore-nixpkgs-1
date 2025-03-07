From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.netgen: rename to python312Packages.netgen-mesher
Date: Fri, 07 Mar 2025 13:01:32 +0000
Message-ID: <387902.patch.f344310e9a1f@nixpkgs.nixlore.dev>
In-Reply-To: <387902@nixpkgs.nixlore.dev>
References: <387902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387902/commits/f344310e9a1f61842df89007e54e4f95582335a3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 308034bcc43c..65fee7a84c83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9395,7 +9395,7 @@ self: super: with self; {
 
   netdisco = callPackage ../development/python-modules/netdisco { };
 
-  netgen = toPythonModule (pkgs.netgen.override { python3Packages = self; });
+  netgen-mesher = toPythonModule (pkgs.netgen.override { python3Packages = self; });
 
   nethsm = callPackage ../development/python-modules/nethsm { };
 
