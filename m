From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zabbix-cli: add anthonyroussel to maintainers
Date: Sat, 05 Oct 2024 20:13:19 +0000
Message-ID: <346725.patch.ae7e7534cdf2@nixpkgs.nixlore.dev>
In-Reply-To: <346725@nixpkgs.nixlore.dev>
References: <346725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346725/commits/ae7e7534cdf2160ff0dfe9fff64df697c8c7b969
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 6229187599a8..16fd8c84b642 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -69,6 +69,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/unioslo/zabbix-cli";
     license = licenses.gpl3Plus;
     mainProgram = "zabbix-cli";
-    maintainers = [ ];
+    maintainers = [ maintainers.anthonyroussel ];
   };
 }
