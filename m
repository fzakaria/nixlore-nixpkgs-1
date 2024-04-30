From: "Eli Flanagan" <lull@sent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.modsecurity-nginx: update owner to owasp-modsecurity
Date: Tue, 30 Apr 2024 20:12:03 +0000
Message-ID: <308083.patch.55dd9b201223@nixpkgs.nixlore.dev>
In-Reply-To: <308083@nixpkgs.nixlore.dev>
References: <308083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308083/commits/55dd9b2012234363b75df9232eb98a2c1c0fc530
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 4d8a1daa81cb..c9475489c855 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -432,7 +432,7 @@ let self = {
     name = "modsecurity";
     src = fetchFromGitHub {
       name = "modsecurity-nginx";
-      owner = "SpiderLabs";
+      owner = "owasp-modsecurity";
       repo = "ModSecurity-nginx";
       rev = "v1.0.3";
       sha256 = "sha256-xp0/eqi5PJlzb9NaUbNnzEqNcxDPyjyNwZOwmlv1+ag=";
@@ -443,7 +443,7 @@ let self = {
 
     meta = with lib; {
       description = "Open source, cross platform web application firewall (WAF)";
-      homepage = "https://github.com/SpiderLabs/ModSecurity";
+      homepage = "https://github.com/owasp-modsecurity/ModSecurity";
       license = with licenses; [ asl20 ];
       maintainers = with maintainers; [ ];
     };
