From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nagios: add anthonyroussel to maintainers
Date: Fri, 10 Nov 2023 11:29:36 +0000
Message-ID: <266648.patch.988db2e188eb@nixpkgs.nixlore.dev>
In-Reply-To: <266648@nixpkgs.nixlore.dev>
References: <266648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266648/commits/988db2e188eb8997648b0bbd4927f2ac5bae3228
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/nagios/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/nagios/default.nix b/pkgs/servers/monitoring/nagios/default.nix
index de6f54c5038a..6f357ccb08c8 100644
--- a/pkgs/servers/monitoring/nagios/default.nix
+++ b/pkgs/servers/monitoring/nagios/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     mainProgram = "nagios";
-    maintainers = with lib.maintainers; [ immae thoughtpolice relrod ];
+    maintainers = with lib.maintainers; [ immae thoughtpolice relrod anthonyroussel ];
   };
 }
