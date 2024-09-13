From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/noXlibs: set meta.maintainers
Date: Fri, 13 Sep 2024 22:35:24 +0000
Message-ID: <341682.patch.78a2891eec24@nixpkgs.nixlore.dev>
In-Reply-To: <341682@nixpkgs.nixlore.dev>
References: <341682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341682/commits/78a2891eec24cd5717c64c5e5ffaff858b255551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index 31838bdf8384..19323f6102f8 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -1,6 +1,8 @@
 { config, lib, ... }:
 
 {
+  meta.maintainers = [ lib.maintainers.SuperSandro2000 ];
+
   options = {
     environment.noXlibs = lib.mkOption {
       type = lib.types.bool;
