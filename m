From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix50: 5.0.41 -> 5.0.46
Date: Tue, 18 Mar 2025 19:02:15 +0000
Message-ID: <391050.patch.3b112a55bb2a@nixpkgs.nixlore.dev>
In-Reply-To: <391050@nixpkgs.nixlore.dev>
References: <391050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391050/commits/3b112a55bb2ae45a6a321316c61db4e01a0da671
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-36460, CVE-2024-22123, CVE-2024-22122, CVE-2024-22121 and CVE-2024-22114.

Changes:
https://www.zabbix.com/rn/rn5.0.46
https://www.zabbix.com/rn/rn5.0.45
https://www.zabbix.com/rn/rn5.0.44
https://www.zabbix.com/rn/rn5.0.43
https://www.zabbix.com/rn/rn5.0.42
---
 pkgs/servers/monitoring/zabbix/versions.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 3c7622bf6587..36c8ff67ad31 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -16,8 +16,8 @@ generic: {
   };
 
   v50 = generic {
-    version = "5.0.41";
-    hash = "sha256-pPvw0lPoK1IpsXc5c8Qu9zFhx2oHJz2bwiX80vrYa58=";
-    vendorHash = "sha256-qLDoNnEFiSrWXbLtYlmQaqY8Rv6JaG8WbMYBlry5Evc=";
+    version = "5.0.46";
+    hash = "sha256-p6OZALpOQG6v70Y20cC2bdlzTINz3JBd9qGWZACfcl4=";
+    vendorHash = "sha256-NgSi6usIbss3WEZCYht46WjxcrdOO3qv8KwwUZwtkk0=";
   };
 }
