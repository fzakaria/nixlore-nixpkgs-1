From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] openbsd.pwd_mkdb: init
Date: Tue, 07 Jan 2025 06:32:15 +0000
Message-ID: <371699.patch.4a43978bc9d0@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/4a43978bc9d0c3c68ea15c52608028b501645e7f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
new file mode 100644
index 000000000000..5329e58e4747
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.sbin/pwd_mkdb";
+}
