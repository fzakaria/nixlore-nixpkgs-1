From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] openbsd.getty: init
Date: Tue, 07 Jan 2025 06:32:16 +0000
Message-ID: <371699.patch.88c61c7a14ff@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/88c61c7a14ff52d7437815c7a5326aec1a612a53
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
new file mode 100644
index 000000000000..baa50c998235
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty/package.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "libexec/getty";
+}
