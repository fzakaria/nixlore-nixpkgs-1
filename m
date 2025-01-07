From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] openbsd.dev_mkdb: init
Date: Tue, 07 Jan 2025 06:32:31 +0000
Message-ID: <371699.patch.76c3f74ea6c1@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/76c3f74ea6c1e7017cd7e52dae02712ee007282c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
new file mode 100644
index 000000000000..ac400e511106
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.sbin/dev_mkdb";
+}
