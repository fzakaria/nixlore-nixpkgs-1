From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] openbsd.kvm_mkdb: init
Date: Tue, 07 Jan 2025 06:32:32 +0000
Message-ID: <371699.patch.069d41d9719f@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/069d41d9719f3f6f0e92b6d4ed8633df35c0bcbf
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
new file mode 100644
index 000000000000..c8c279f1f6a9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.sbin/kvm_mkdb";
+}
