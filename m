From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openbsd.umount: init
Date: Wed, 12 Feb 2025 18:35:20 +0000
Message-ID: <381515.patch.f585ece291b2@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/f585ece291b219aff36fef7e5a5532ab55e326d0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
new file mode 100644
index 000000000000..c6b80f18f78a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  mkDerivation,
+}:
+
+mkDerivation {
+  path = "sbin/umount";
+  meta.mainProgram = "ummount";
+  meta.platforms = lib.platforms.openbsd;
+}
