From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] nixos/piped: add default ports
Date: Thu, 11 Jul 2024 02:34:24 +0000
Message-ID: <326238.patch.27876811b768@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/27876811b768291dfcc1699812221f3d15de9804
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 1216ae4e0c33..be1d0a6cb2e1 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -90,6 +90,7 @@ in {
       port = lib.mkOption {
         type = lib.types.port;
         example = 8000;
+        default = 28769;
         description = ''
           The port Piped Backend should listen on.
 
@@ -160,6 +161,7 @@ in {
       port = lib.mkOption {
         type = lib.types.port;
         example = 8001;
+        default = 28784;
         description = ''
           The port Piped Proxy should listen on.
 
