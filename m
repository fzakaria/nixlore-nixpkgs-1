From: "SebastianStork" <sebastian.stork@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/logind: add "sleep" option to logindHandlerType
Date: Mon, 10 Mar 2025 19:29:51 +0000
Message-ID: <388792.patch.e0258ad13517@nixpkgs.nixlore.dev>
In-Reply-To: <388792@nixpkgs.nixlore.dev>
References: <388792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388792/commits/e0258ad13517df3418167ea03d52e76f6b256e16
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "systemctl sleep" command was added in systemd v256.
---
 nixos/modules/system/boot/systemd/logind.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
index 80457e51d216..456d0d99b075 100644
--- a/nixos/modules/system/boot/systemd/logind.nix
+++ b/nixos/modules/system/boot/systemd/logind.nix
@@ -18,6 +18,7 @@ let
     "hibernate"
     "hybrid-sleep"
     "suspend-then-hibernate"
+    "sleep"
     "lock"
   ];
 in
