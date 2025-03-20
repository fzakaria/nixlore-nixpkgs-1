From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.clarifai: fix build
Date: Thu, 20 Mar 2025 00:40:16 +0000
Message-ID: <391416.patch.3fb1911c746e@nixpkgs.nixlore.dev>
In-Reply-To: <391416@nixpkgs.nixlore.dev>
References: <391416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391416/commits/3fb1911c746e856743e6453a2ae5906d495e675c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarifai/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index 604f93d87e59..433df5084cb5 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
+    "click"
     "fsspec"
     "schema"
   ];
