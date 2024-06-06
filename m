From: "Raphael Zimmermann" <mail@raphael.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.njs: 0.8.1 -> 0.8.4
Date: Thu, 06 Jun 2024 08:12:17 +0000
Message-ID: <317683.patch.5b25b69ce605@nixpkgs.nixlore.dev>
In-Reply-To: <317683@nixpkgs.nixlore.dev>
References: <317683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317683/commits/5b25b69ce60504cc45ba263e06b98cb483325c49
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index f06b5b9426f2..ee280fb8aef7 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -506,8 +506,8 @@ let self = {
     name = "njs";
     src = fetchhg {
       url = "https://hg.nginx.org/njs";
-      rev = "0.8.1";
-      sha256 = "sha256-bFHrcA1ROMwYf+s0EWOXzkru6wvfRLvjvN8BV/r2tMc=";
+      rev = "0.8.4";
+      sha256 = "sha256-SooPFx4WNEezPD+W/wmMLY+FdkGRoojLNUFbhn3Riyg=";
       name = "nginx-njs";
     };
 
