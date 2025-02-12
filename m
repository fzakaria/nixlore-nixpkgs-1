From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbsd.reboot: init
Date: Wed, 12 Feb 2025 19:55:03 +0000
Message-ID: <381531.patch.e08317b18d89@nixpkgs.nixlore.dev>
In-Reply-To: <381531@nixpkgs.nixlore.dev>
References: <381531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381531/commits/e08317b18d899402db370f6d8a7c16baf2f68be7
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
new file mode 100644
index 000000000000..946f8427b87a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/reboot";
+}
