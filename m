From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python312Packages.dask-glm: add GaetanLepage as maintainer
Date: Fri, 07 Feb 2025 10:58:59 +0000
Message-ID: <380052.patch.f13093650700@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/f1309365070057256fdd32bc63ece36278ec3b5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-glm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
index a4bead52b43b..7fbb0359e2ca 100644
--- a/pkgs/development/python-modules/dask-glm/default.nix
+++ b/pkgs/development/python-modules/dask-glm/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/dask/dask-glm/";
     license = licenses.bsd3;
     maintainers = [ ];
+    maintainers = with maintainers; [ GaetanLepage ];
   };
 }
