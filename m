From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] openbsd.mtree: init
Date: Tue, 07 Jan 2025 06:32:18 +0000
Message-ID: <371699.patch.ee56f3d60756@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/ee56f3d607563b73dc733b904e3c24a4101c63fc
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
new file mode 100644
index 000000000000..733518920c6e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.sbin/mtree";
+}
