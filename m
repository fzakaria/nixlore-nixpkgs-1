From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: remove patch warning from allowAuxiliaryImperativeNetworks option
Date: Fri, 17 Jan 2025 23:06:12 +0000
Message-ID: <374666.patch.c01d4db06471@nixpkgs.nixlore.dev>
In-Reply-To: <374666@nixpkgs.nixlore.dev>
References: <374666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374666/commits/c01d4db06471bc360b00b334518ac069b3c27ec0
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was removed in #330386.
---
 nixos/modules/services/networking/wpa_supplicant.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 536aebe4931c..69c3f25d1870 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -220,8 +220,6 @@ in
             Whether to allow configuring networks "imperatively" (e.g. via
             `wpa_supplicant_gui`) and declaratively via
             [](#opt-networking.wireless.networks).
-
-            Please note that this adds a custom patch to `wpa_supplicant`.
           '';
         };
 
