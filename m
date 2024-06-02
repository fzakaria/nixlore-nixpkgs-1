From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clickhouse-backup: support on all platforms
Date: Sun, 02 Jun 2024 03:31:51 +0000
Message-ID: <316586.patch.5272d01c2596@nixpkgs.nixlore.dev>
In-Reply-To: <316586@nixpkgs.nixlore.dev>
References: <316586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316586/commits/5272d01c259689f536df0fc4667770582a403ed0
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/clickhouse-backup/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/database/clickhouse-backup/default.nix b/pkgs/development/tools/database/clickhouse-backup/default.nix
index 0422998566e3..c3aa4501ce52 100644
--- a/pkgs/development/tools/database/clickhouse-backup/default.nix
+++ b/pkgs/development/tools/database/clickhouse-backup/default.nix
@@ -35,7 +35,6 @@ buildGoModule rec {
     mainProgram = "clickhouse-backup";
     homepage = "https://github.com/AlexAkulov/clickhouse-backup";
     license = licenses.mit;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ devusb ];
   };
 }
