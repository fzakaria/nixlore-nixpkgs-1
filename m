From: "thegarchivist" <aog@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid: add long description
Date: Mon, 28 Oct 2024 00:32:06 +0000
Message-ID: <351784.patch.c55e0756b703@nixpkgs.nixlore.dev>
In-Reply-To: <351784@nixpkgs.nixlore.dev>
References: <351784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351784/commits/c55e0756b703bc0bb5076a8a199775e725da8330
X-GitHub-Login: thegarchivist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index 661e6fe6581d..be2fae3d76dc 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -98,6 +98,10 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Container-based approach to boot a full Android system on a regular GNU/Linux system";
+    longDescription = ''
+      A container-based approach to boot a full Android system on regular GNU/Linux systems running Wayland based desktop environments.
+      To install on NixOS, please use the option `virtualisation.waydroid.enable = true`.
+    '';
     mainProgram = "waydroid";
     homepage = "https://github.com/waydroid/waydroid";
     license = lib.licenses.gpl3Only;
