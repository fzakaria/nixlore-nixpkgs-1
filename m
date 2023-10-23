From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gammastep: set meta.mainProgram
Date: Mon, 23 Oct 2023 06:06:48 +0000
Message-ID: <262862.patch.5fa84309f580@nixpkgs.nixlore.dev>
In-Reply-To: <262862@nixpkgs.nixlore.dev>
References: <262862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262862/commits/5fa84309f580d91bf9416aa6d52d0978a28a8cf4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 3130d30d8c83..c66b32696bba 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -138,6 +138,7 @@ rec {
       longDescription = "Gammastep"
         + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
+      mainProgram = "gammastep";
       maintainers = [ lib.maintainers.primeos ] ++ redshift.meta.maintainers;
     };
   };
