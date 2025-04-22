From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packages-config: remove zabbix50
Date: Tue, 22 Apr 2025 21:06:40 +0000
Message-ID: <400939.patch.630d9199748f@nixpkgs.nixlore.dev>
In-Reply-To: <400939@nixpkgs.nixlore.dev>
References: <400939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400939/commits/630d9199748f1cf6f4b5b6eac33ee89923d32d8f
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zabbix50 was removed, but missed in packageOverrides
---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 8c8d1686c70d..853a330b2fc4 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -24,7 +24,6 @@
         rPackages
         roundcubePlugins
         sourceHanPackages
-        zabbix50
         zabbix60
         ;
 
