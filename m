From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: Add libvirt
Date: Mon, 28 Oct 2024 14:57:38 +0000
Message-ID: <351909.patch.c02f9d7a5d9c@nixpkgs.nixlore.dev>
In-Reply-To: <351909@nixpkgs.nixlore.dev>
References: <351909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351909/commits/c02f9d7a5d9c26e0be59c6f114b41ec98bb90951
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 4bf70a004d3e..f65d84e4e7ab 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -12,6 +12,7 @@
 , defusedxml
 , gitpython
 , libcloud
+, libvirt
 , mwclient
 , paramiko
 , pillow
@@ -73,6 +74,7 @@ buildPythonApplication rec {
     defusedxml
     gitpython
     libcloud
+    libvirt
     mwclient
     paramiko
     pillow
