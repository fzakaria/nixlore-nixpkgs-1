From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] labelImg: add missing `distutils` runtime dependency
Date: Mon, 26 May 2025 14:28:16 +0000
Message-ID: <411128.patch.c3c09acbaa38@nixpkgs.nixlore.dev>
In-Reply-To: <411128@nixpkgs.nixlore.dev>
References: <411128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411128/commits/c3c09acbaa38eb61d236045f914809d0c41745a0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labelImg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/labelImg/package.nix b/pkgs/by-name/la/labelImg/package.nix
index b61092095590..739ee325fd95 100644
--- a/pkgs/by-name/la/labelImg/package.nix
+++ b/pkgs/by-name/la/labelImg/package.nix
@@ -27,6 +27,7 @@ python3Packages.buildPythonApplication rec {
     })
   ];
   propagatedBuildInputs = with python3Packages; [
+    distutils
     pyqt5
     lxml
   ];
