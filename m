From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wireplumber: fix incorrect option name in docs
Date: Thu, 29 Feb 2024 12:47:21 +0000
Message-ID: <292326.patch.b97450b00741@nixpkgs.nixlore.dev>
In-Reply-To: <292326@nixpkgs.nixlore.dev>
References: <292326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292326/commits/b97450b007413d76e4a30186679d3f5113e13ffb
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/wireplumber.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index 99aea8facb16..27861858f619 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -108,7 +108,7 @@ in
                   )
                   config.environment.etc
               )) == 1;
-          message = "Using `environment.etc.\"wireplumber<...>\"` directly is no longer supported in 24.05. Use `services.wireplumber.configPackages` instead.";
+          message = "Using `environment.etc.\"wireplumber<...>\"` directly is no longer supported in 24.05. Use `services.pipewire.wireplumber.configPackages` instead.";
         }
       ];
 
