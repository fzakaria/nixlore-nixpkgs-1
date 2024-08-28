From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.pyopencl: add compyte to the imports check
Date: Wed, 28 Aug 2024 12:29:12 +0000
Message-ID: <337923.patch.fe853def7b09@nixpkgs.nixlore.dev>
In-Reply-To: <337923@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923/commits/fe853def7b09f462e963db6886d79e57b7db3f3f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 62afa4959d7b..c2a04c824cac 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -79,6 +79,7 @@ buildPythonPackage rec {
     "pyopencl"
     "pyopencl.array"
     "pyopencl.cltypes"
+    "pyopencl.compyte"
     "pyopencl.elementwise"
     "pyopencl.tools"
   ];
