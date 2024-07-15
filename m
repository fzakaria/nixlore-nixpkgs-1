From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.ydotool: remove invalid systemd directive
Date: Mon, 15 Jul 2024 09:55:36 +0000
Message-ID: <327324.patch.10c8868b7fa7@nixpkgs.nixlore.dev>
In-Reply-To: <327324@nixpkgs.nixlore.dev>
References: <327324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327324/commits/10c8868b7fa7fb6c5f0ffc5a88bf09a9e6cc2e54
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #327156
---
 nixos/modules/programs/ydotool.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index 643a5d369f3f..3377ae426261 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -68,7 +68,6 @@ in
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
         ProtectSystem = "strict";
-        ProtectUser = true;
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
