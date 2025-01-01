From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-horizon-client: add libpng, fix app
Date: Wed, 01 Jan 2025 14:39:20 +0000
Message-ID: <369970.patch.a85e66ab709e@nixpkgs.nixlore.dev>
In-Reply-To: <369970@nixpkgs.nixlore.dev>
References: <369970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369970/commits/a85e66ab709ee8239d22c5ad57ddddc11cb91312
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #367060

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../networking/remote/vmware-horizon-client/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index bfbcd8a8ab50..95c41b763900 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -88,6 +88,7 @@ let
       harfbuzz
       liberation_ttf
       libjpeg
+      libpng
       libpulseaudio
       libtiff
       libudev0-shim
