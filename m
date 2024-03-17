From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/72] freebsd.libdl: init
Date: Sun, 17 Mar 2024 07:48:20 +0000
Message-ID: <296581.patch.5e29ff75bed5@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/5e29ff75bed5ba0dceb0414f5bbd9165e0a836e5
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/by-name/libdl.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libdl.nix

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libdl.nix b/pkgs/os-specific/bsd/freebsd/by-name/libdl.nix
new file mode 100644
index 000000000000..513b9a0bd858
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libdl.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libdl";
+  extraPaths = ["lib/libc" "libexec/rtld-elf"];
+  buildInputs = [];
+  clangFixup = true;
+}
