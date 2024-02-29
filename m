From: "Pietro Benati Carrara" <piticarrara@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azuredatastudio: add libsecret to LD_LIBRARY_PATH
Date: Thu, 29 Feb 2024 17:12:24 +0000
Message-ID: <292362.patch.2c35b4ba349a@nixpkgs.nixlore.dev>
In-Reply-To: <292362@nixpkgs.nixlore.dev>
References: <292362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292362/commits/2c35b4ba349a6b95bd1f957a872a08625271d583
X-GitHub-Login: PietroCarrara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/azuredatastudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index ff441f672a50..f0152d7fb941 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -18,6 +18,7 @@
 , gtk3
 , icu
 , libdrm
+, libsecret
 , libunwind
 , libuuid
 , libxkbcommon
@@ -139,6 +140,7 @@ stdenv.mkDerivation rec {
       nss
       nspr
       libdrm
+      libsecret
       xorg.libX11
       xorg.libxcb
       xorg.libXcomposite
