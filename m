From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: remove changefinder
Date: Thu, 05 Sep 2024 13:49:52 +0000
Message-ID: <339803.patch.53db73d61ea0@nixpkgs.nixlore.dev>
In-Reply-To: <339803@nixpkgs.nixlore.dev>
References: <339803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339803/commits/53db73d61ea02112aa19477efcee46595a9971b9
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 0929b0ab5171..6e18ef562b8f 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -218,7 +218,6 @@ in {
       ps.psycopg2
       ps.python-ldap
       ps.netdata-pandas
-      ps.changefinder
     ]);
 
     services.netdata.configDir.".opt-out-from-anonymous-statistics" = mkIf (!cfg.enableAnalyticsReporting) (pkgs.writeText ".opt-out-from-anonymous-statistics" "");
