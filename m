From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] openbsd.ifconfig: init
Date: Tue, 07 Jan 2025 06:32:27 +0000
Message-ID: <371699.patch.36289258dd83@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/36289258dd83c9eefc0137602844cdb54355a450
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
new file mode 100644
index 000000000000..b47c28b9c165
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/ifconfig";
+}
