From: "res0Nanz" <8792460+res0Nanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/networkd-dispatcher: fix links in doc
Date: Wed, 19 Jun 2024 17:15:07 +0000
Message-ID: <321079.patch.16d8c11a3345@nixpkgs.nixlore.dev>
In-Reply-To: <321079@nixpkgs.nixlore.dev>
References: <321079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321079/commits/16d8c11a33452b57e4604c9644953e7b6897a127
X-GitHub-Login: res0Nanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ill-formatted markdown links fixed.
---
 nixos/modules/services/networking/networkd-dispatcher.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
index 039888e3c064..dc8a5e6d7419 100644
--- a/nixos/modules/services/networking/networkd-dispatcher.nix
+++ b/nixos/modules/services/networking/networkd-dispatcher.nix
@@ -13,7 +13,7 @@ in {
 
       enable = mkEnableOption ''
         Networkd-dispatcher service for systemd-networkd connection status
-        change. See [https://gitlab.com/craftyguy/networkd-dispatcher](upstream instructions)
+        change. See [upstream instructions](https://gitlab.com/craftyguy/networkd-dispatcher)
         for usage.
       '';
 
@@ -35,7 +35,7 @@ in {
         '';
         description = ''
           Declarative configuration of networkd-dispatcher rules. See
-          [https://gitlab.com/craftyguy/networkd-dispatcher](upstream instructions)
+          [upstream instructions](https://gitlab.com/craftyguy/networkd-dispatcher)
           for an introduction and example scripts.
         '';
         type = types.attrsOf (types.submodule {
