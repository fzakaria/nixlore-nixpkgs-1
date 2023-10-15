From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qmk: add wb32 flash tool
Date: Sun, 15 Oct 2023 09:46:31 +0000
Message-ID: <261182.patch.a56440e9afa6@nixpkgs.nixlore.dev>
In-Reply-To: <261182@nixpkgs.nixlore.dev>
References: <261182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261182/commits/a56440e9afa68f2d8d4eaa968b29e68cbe59ad0d
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index 598258d5cf04..ce0a11c10c83 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -5,6 +5,7 @@
 , avrdude
 , dfu-programmer
 , dfu-util
+, wb32-dfu-updater
 , gcc-arm-embedded
 , gnumake
 , teensy-loader-cli
@@ -38,6 +39,7 @@ python3.pkgs.buildPythonApplication rec {
     avrdude
     dfu-programmer
     dfu-util
+    wb32-dfu-updater
     teensy-loader-cli
     gcc-arm-embedded
     gnumake
