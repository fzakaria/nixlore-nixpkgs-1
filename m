From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.rnginline: relax deps; unbreak
Date: Sat, 11 May 2024 04:31:05 +0000
Message-ID: <310749.patch.59729c24fc6c@nixpkgs.nixlore.dev>
In-Reply-To: <310749@nixpkgs.nixlore.dev>
References: <310749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310749/commits/59729c24fc6c469f08f38513416f8c61af62d033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rnginline/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rnginline/default.nix b/pkgs/development/python-modules/rnginline/default.nix
index acea2482f32c..8ff1d9fd398c 100644
--- a/pkgs/development/python-modules/rnginline/default.nix
+++ b/pkgs/development/python-modules/rnginline/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "docopt-ng"
+    "importlib-metadata"
+    "lxml"
   ];
 
   propagatedBuildInputs = [
