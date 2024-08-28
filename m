From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.pyopencl: add GaetanLepage as maintainer
Date: Wed, 28 Aug 2024 12:29:13 +0000
Message-ID: <337923.patch.68079f8393e5@nixpkgs.nixlore.dev>
In-Reply-To: <337923@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923/commits/68079f8393e5c916e8d969c409272f9a09964eae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index c2a04c824cac..eaa336e933c8 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -89,5 +89,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pyopencl/pyopencl";
     changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
