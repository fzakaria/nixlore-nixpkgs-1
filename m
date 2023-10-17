From: "Alessandro Suha" <github@plarp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 17 Oct 2023 19:11:48 +0000
Message-ID: <261695.patch.5ce3615e6737@nixpkgs.nixlore.dev>
In-Reply-To: <261695@nixpkgs.nixlore.dev>
References: <261695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261695/commits/5ce3615e6737a313d49dd23efa5ed74b8aa2ac28
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import the correct package name
---
 pkgs/development/python-modules/pythonnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 5a2272c668c3..83dd9ffed789 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -4,7 +4,7 @@
 , pytestCheckHook
 , pycparser
 , psutil
-, dotnet-sdk
+, dotnet-sdk-sts
 , buildDotnetModule
 , clr-loader
 , setuptools
@@ -38,7 +38,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [
     setuptools
-    dotnet-sdk
+    dotnet-sdk-sts
   ];
 
   propagatedBuildInputs = [
