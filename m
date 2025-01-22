From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-linstor: 0.3.1 -> 0.3.2
Date: Wed, 22 Jan 2025 10:23:40 +0000
Message-ID: <375778.patch.b187e90bd249@nixpkgs.nixlore.dev>
In-Reply-To: <375778@nixpkgs.nixlore.dev>
References: <375778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375778/commits/b187e90bd2498810e0c6e69064ea70a35b4f3333
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-linstor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-linstor/package.nix b/pkgs/by-name/ku/kubectl-linstor/package.nix
index 1972af6b1af6..6910526937fa 100644
--- a/pkgs/by-name/ku/kubectl-linstor/package.nix
+++ b/pkgs/by-name/ku/kubectl-linstor/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "kubectl-linstor";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "piraeusdatastore";
     repo = "kubectl-linstor";
     tag = "v${version}";
-    hash = "sha256-1wXhrnQlOIg2mJi6DhHGcb+OxSblDq+V95pZ5bl72R4=";
+    hash = "sha256-Fmy925eGGmXGoIT3EXmZDnHyu6nN7Rkgl2vQOhesqD4=";
   };
 
   vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
