From: "Stel Clementine" <dev@stelclementine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: add missing runtime dependency usbutils (#423866)
Date: Wed, 09 Jul 2025 19:01:43 +0000
Message-ID: <423868.patch.dfb143ed84e0@nixpkgs.nixlore.dev>
In-Reply-To: <423868@nixpkgs.nixlore.dev>
References: <423868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423868/commits/dfb143ed84e029c8300e586c412f9bfb4f9659de
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index ad8c677ea5b6..79598e9df1bc 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -19,6 +19,7 @@
   smartmontools,
   systemd,
   udevCheckHook,
+  usbutils,
   util-linux,
   x86_energy_perf_policy,
   # RDW only works with NetworkManager, and thus is optional with default off
@@ -104,6 +105,7 @@ stdenv.mkDerivation rec {
           perl
           smartmontools
           systemd
+          usbutils
           util-linux
         ]
         ++ lib.optional enableRDW networkmanager
