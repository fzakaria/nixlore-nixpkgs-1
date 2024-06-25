From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nextcloud: 29.0.2 -> 29.0.3
Date: Tue, 25 Jun 2024 12:52:01 +0000
Message-ID: <322409.patch.1f721dc55ff0@nixpkgs.nixlore.dev>
In-Reply-To: <322409@nixpkgs.nixlore.dev>
References: <322409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322409/commits/1f721dc55ff03b8d3308b8abde02e2b4e557d4cd
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v29.0.3
(cherry picked from commit 9b1cfa27a00a9d200facc2dd2e791c14366664f9)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 96559d7dc02b..61a1bbef71e1 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -55,8 +55,8 @@ in {
   };
 
   nextcloud29 = generic {
-    version = "29.0.2";
-    hash = "sha256-LUnSl9w0AJICEFeCPo54oxK8APVt59hneseQWQkYqxc=";
+    version = "29.0.3";
+    hash = "sha256-pZludkwSCSf4hE2PWyjHNrji8ygLEgvhOivXcxzbf9Q=";
     packages = nextcloud29Packages;
   };
 
