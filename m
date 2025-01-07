From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] openbsd.ttyflags: init
Date: Tue, 07 Jan 2025 06:32:33 +0000
Message-ID: <371699.patch.c08ca11683f9@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/c08ca11683f983246f13cf3aa913483e9d1185dd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
new file mode 100644
index 000000000000..da0099b6bceb
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/ttyflags";
+}
