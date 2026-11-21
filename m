From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix60.*: Drop
Date: Sat, 21 Nov 2026 11:47:17 +0000
Message-ID: <591252.patch.88d29ac0ebfc@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252/commits/88d29ac0ebfc53fdf8375d84aefff658b2298aac
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121114717.735azol0W2KC9-xYvR4TOR3ljoMHKGkF8Dyj6dFaQkY@z>

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87b3a598acfc..d054ba426201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7035,7 +7035,7 @@ with pkgs;
 
   zabbix74 = recurseIntoAttrs (zabbixFor "v74");
   zabbix70 = recurseIntoAttrs (zabbixFor "v70");
-  zabbix60 = recurseIntoAttrs (zabbixFor "v60");
+  zabbix60 = lib.warn "Zabbix 6.0 will be deprecated on February 28, 2027. Please upgrade: https://www.zabbix.com/documentation/current/en/manual/installation/upgrade" (recurseIntoAttrs (zabbixFor "v60"));
 
   zabbix = zabbix74;
 
