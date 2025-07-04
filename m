From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-bare: add pipewire support
Date: Fri, 04 Jul 2025 17:00:03 +0000
Message-ID: <422466.patch.7b4794ea7643@nixpkgs.nixlore.dev>
In-Reply-To: <422466@nixpkgs.nixlore.dev>
References: <422466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422466/commits/7b4794ea7643a712a6bbe88500314993db2a64a0
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 149abd2f592c..c7c19c69ac23 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -26,6 +26,7 @@
   libgbm,
   nixosTests,
   nvidia_cg_toolkit,
+  pipewire,
   pkg-config,
   python3,
   qt5,
@@ -108,6 +109,7 @@ stdenv.mkDerivation rec {
       libv4l
       libxkbcommon
       libgbm
+      pipewire
       udev
     ];
 
