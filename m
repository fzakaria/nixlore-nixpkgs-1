From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openbsd.mknod: init
Date: Wed, 12 Feb 2025 18:35:23 +0000
Message-ID: <381515.patch.d3d66c33c665@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/d3d66c33c6652db204718d0005be6f45e1a48d12
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
new file mode 100644
index 000000000000..fcafa37185de
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/mknod";
+  meta.mainProgram = "mknod";
+  meta.platforms = lib.platforms.openbsd;
+}
