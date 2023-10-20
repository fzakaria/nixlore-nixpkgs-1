From: "William McKinnon" <contact@willmckinnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: spacing
Date: Fri, 20 Oct 2023 03:22:03 +0000
Message-ID: <262191.patch.9bfc6b9c435e@nixpkgs.nixlore.dev>
In-Reply-To: <262191@nixpkgs.nixlore.dev>
References: <262191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262191/commits/9bfc6b9c435e1ddfcd4aa8fc0aca3c56e94f182f
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index b7ee3ff93380..6b160e02e88c 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -288,12 +288,12 @@ in {
                   };
 
                   introducer = mkOption {
-                  type = types.bool;
-                  default = false;
-                  description = mdDoc ''
-                    Automatically add new devices connected to this device.
-                    See <https://docs.syncthing.net/users/introducer.html>.
-                  '';
+                    type = types.bool;
+                    default = false;
+                    description = mdDoc ''
+                      Automatically add new devices connected to this device.
+                      See <https://docs.syncthing.net/users/introducer.html>.
+                    '';
                   };
 
                 };
