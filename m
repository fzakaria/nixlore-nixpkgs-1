From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwebrx: s/alsaUtils/alsa-utils/
Date: Thu, 03 Oct 2024 21:56:50 +0000
Message-ID: <346259.patch.48b4aa8eae37@nixpkgs.nixlore.dev>
In-Reply-To: <346259@nixpkgs.nixlore.dev>
References: <346259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346259/commits/48b4aa8eae376e140698bef3c754814e716701fb
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows running with allowAliases = false
---
 nixos/modules/services/web-apps/openwebrx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
index 614eb963b4a3..2ac187dc88c9 100644
--- a/nixos/modules/services/web-apps/openwebrx.nix
+++ b/nixos/modules/services/web-apps/openwebrx.nix
@@ -18,7 +18,7 @@ in
         codec2
         js8call
         m17-cxx-demod
-        alsaUtils
+        alsa-utils
         netcat
       ];
       serviceConfig = {
