From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] openbsd.cmp: init
Date: Tue, 07 Jan 2025 06:32:30 +0000
Message-ID: <371699.patch.2ad0fca9cdfa@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/2ad0fca9cdfa06fe717039e28f8c18b1a3124975
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
new file mode 100644
index 000000000000..7664d9e2e6c9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/cmp";
+}
