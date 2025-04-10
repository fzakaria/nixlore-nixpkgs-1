From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bokeh: fix build (add missing runtime dependency)
Date: Thu, 10 Apr 2025 16:52:35 +0000
Message-ID: <397737.patch.6a65af671cb3@nixpkgs.nixlore.dev>
In-Reply-To: <397737@nixpkgs.nixlore.dev>
References: <397737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397737/commits/6a65af671cb362d64cfa8a2f5528659dbd181a83
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/bokeh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 1e0cecd6e26e..ac3e495b6d33 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -86,7 +86,6 @@ buildPythonPackage rec {
     geckodriver
     isort
     json5
-    narwhals
     nbconvert
     networkx
     psutil
@@ -113,6 +112,7 @@ buildPythonPackage rec {
     pyyaml
     tornado
     xyzservices
+    narwhals
   ];
 
   doCheck = false; # need more work
