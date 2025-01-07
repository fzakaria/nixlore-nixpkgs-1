From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] openbsd.login: init
Date: Tue, 07 Jan 2025 06:32:19 +0000
Message-ID: <371699.patch.669fa6145cc4@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/669fa6145cc44f440c510ef39f56286aecff2d9a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/login.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/login.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
new file mode 100644
index 000000000000..a1d941d2a66a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
@@ -0,0 +1,10 @@
+{
+  mkDerivation,
+  libutil,
+}:
+mkDerivation {
+  path = "usr.bin/login";
+  buildInputs = [
+    libutil
+  ];
+}
