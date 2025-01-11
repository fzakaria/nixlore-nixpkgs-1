From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] .
Date: Sat, 11 Jan 2025 17:30:21 +0000
Message-ID: <372991.patch.1a61d4a26e83@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/1a61d4a26e83ab3384140392ef7dc8af552fde7f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index ffa6a6acba62..af1f27586676 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -65,7 +65,7 @@ desktopItem = makeDesktopItem rec {
 };
   acesx86_64 = writeShellApplication rec {
   name = "acesx86_64";
-  nativeBuildInputs = [ bash ];
+  nativeBuildInputs = [ ${pkgs.bash} ];
   text = ''
     #!/bin/bash
     export ACES64_DIR=$HOME/.aces64
