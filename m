From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] programs.ydotool: remove invalid systemd directive
Date: Mon, 22 Jul 2024 14:48:49 +0000
Message-ID: <329172.patch.651684c92bcd@nixpkgs.nixlore.dev>
In-Reply-To: <329172@nixpkgs.nixlore.dev>
References: <329172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329172/commits/651684c92bcd858f284104c5d9b4a7861ebf6003
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #327156

(cherry picked from commit 10c8868b7fa7fb6c5f0ffc5a88bf09a9e6cc2e54)
---
 nixos/modules/programs/ydotool.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index f639e9283de4..cb8b0e9db21f 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -59,7 +59,6 @@ in
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
         ProtectSystem = "strict";
-        ProtectUser = true;
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
