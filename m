From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: Add libvirt
Date: Mon, 28 Oct 2024 18:19:33 +0000
Message-ID: <351951.patch.04f2513a2299@nixpkgs.nixlore.dev>
In-Reply-To: <351951@nixpkgs.nixlore.dev>
References: <351951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351951/commits/04f2513a229955a44397155086aa4aafec946cb2
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index d8699f481089..494dcb78a905 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -60,6 +60,7 @@ python3Packages.buildPythonApplication {
     defusedxml
     gitpython
     libcloud
+    libvirt
     mwclient
     oscrypto
     paramiko
