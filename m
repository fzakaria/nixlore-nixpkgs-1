From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: Add libvirt
Date: Thu, 07 Nov 2024 13:30:57 +0000
Message-ID: <354232.patch.fda87a43a946@nixpkgs.nixlore.dev>
In-Reply-To: <354232@nixpkgs.nixlore.dev>
References: <354232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354232/commits/fda87a43a9465ff5392dcbcce3fabb5e80322a10
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04f2513a229955a44397155086aa4aafec946cb2)
---
 pkgs/development/tools/fdroidserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 4bf70a004d3e..b92747633417 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -73,6 +73,7 @@ buildPythonApplication rec {
     defusedxml
     gitpython
     libcloud
+    libvirt
     mwclient
     paramiko
     pillow
