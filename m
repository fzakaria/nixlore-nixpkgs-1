From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kryoflux: fix typo programs.kryoflux -> hardware.kryoflux
Date: Tue, 15 Jul 2025 18:06:23 +0000
Message-ID: <425519.patch.dba9b2cb9c73@nixpkgs.nixlore.dev>
In-Reply-To: <425519@nixpkgs.nixlore.dev>
References: <425519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425519/commits/dba9b2cb9c73110b5603e209a187f8617a8c9966
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/kryoflux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/kryoflux.nix b/nixos/modules/hardware/kryoflux.nix
index fc46f2d0bbf4..3e3110e5773a 100644
--- a/nixos/modules/hardware/kryoflux.nix
+++ b/nixos/modules/hardware/kryoflux.nix
@@ -6,11 +6,11 @@
 }:
 
 let
-  cfg = config.programs.kryoflux;
+  cfg = config.hardware.kryoflux;
 
 in
 {
-  options.programs.kryoflux = {
+  options.hardware.kryoflux = {
     enable = lib.mkOption {
       type = lib.types.bool;
       default = false;
