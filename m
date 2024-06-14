From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tests/nvidia-container-toolkit: hardware.opengl -> graphics
Date: Fri, 14 Jun 2024 08:13:45 +0000
Message-ID: <319772.patch.d970b4d6cd3c@nixpkgs.nixlore.dev>
In-Reply-To: <319772@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772/commits/d970b4d6cd3c297865b4d2b083cd4b3f523ed973
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nvidia-container-toolkit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index 3cad0f6fc227..8c4fa9b6e933 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -126,7 +126,7 @@ import ./make-test-python.nix (
               open = true;
               package = config.boot.kernelPackages.nvidiaPackages.stable.open;
             };
-            opengl.enable = true;
+            graphics.enable = true;
           };
           virtualisation.containers.enable = true;
         };
@@ -149,7 +149,7 @@ import ./make-test-python.nix (
               open = true;
               package = config.boot.kernelPackages.nvidiaPackages.stable.open;
             };
-            opengl.enable = true;
+            graphics.enable = true;
           };
           virtualisation.containers.enable = true;
         };
