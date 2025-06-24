From: =?utf-8?q?Jo=C3=A3o_Pedro_Sotto_Maior?= <jpmaior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: 5.80 -> 5.83
Date: Tue, 24 Jun 2025 19:13:46 +0000
Message-ID: <419657.patch.da38959eeaba@nixpkgs.nixlore.dev>
In-Reply-To: <419657@nixpkgs.nixlore.dev>
References: <419657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419657/commits/da38959eeaba224303563fb78949a88de6d3cba9
X-GitHub-Login: jpmaior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 0eacc0f08141..265e424aa78e 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.80";
+  version = "5.83";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pNC8oymWkfBtW9l3O4VGOCBKUaUCbEKwrX8cbPFrRZo=";
+    hash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
   };
 
   buildInputs = [
