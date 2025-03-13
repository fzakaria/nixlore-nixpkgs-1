From: "SebastianStork" <sebastian.stork@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nixos/logind: add "sleep" option to logindHandlerType
Date: Thu, 13 Mar 2025 03:20:21 +0000
Message-ID: <389421.patch.855434e25953@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/855434e25953a8c22d66c16fdebb5b359e4f2aaf
X-GitHub-Login: sandptel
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
