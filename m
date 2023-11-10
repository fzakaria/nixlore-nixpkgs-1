From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nagios: add meta.{changelog,mainProgram}
Date: Fri, 10 Nov 2023 11:29:35 +0000
Message-ID: <266648.patch.cddf65aeaa54@nixpkgs.nixlore.dev>
In-Reply-To: <266648@nixpkgs.nixlore.dev>
References: <266648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266648/commits/cddf65aeaa542996f9e986f3005e5718e8ffbfdd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/nagios/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/nagios/default.nix b/pkgs/servers/monitoring/nagios/default.nix
index 608242475b44..de6f54c5038a 100644
--- a/pkgs/servers/monitoring/nagios/default.nix
+++ b/pkgs/servers/monitoring/nagios/default.nix
@@ -68,8 +68,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A host, service and network monitoring program";
     homepage = "https://www.nagios.org/";
+    changelog = "https://github.com/NagiosEnterprises/nagioscore/blob/nagios-${version}/Changelog";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
+    mainProgram = "nagios";
     maintainers = with lib.maintainers; [ immae thoughtpolice relrod ];
   };
 }
