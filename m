From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lldap: use stable patch url
Date: Thu, 08 Aug 2024 01:25:08 +0000
Message-ID: <333125.patch.a92a81b35651@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/a92a81b35651df189076109a12493a8aa4a48388
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 895b36355bd3..0dfe9dcb1304 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -44,7 +44,8 @@ let
 
     patches = [
       (fetchpatch {
-        url = "https://github.com/lldap/lldap/pull/947.patch";
+        ## https://github.com/lldap/lldap/pull/947
+        url = "https://github.com/lldap/lldap/compare/6aa9303339ac1793b4be9ae01c56a6369a5d77f0...620939be9c8c32f8ace4519cc49a7ac07d88fe87.patch";
         hash = "sha256-MlVP/2+qdRrCLsfJebq1F/uQTjYLT+b+0U8utx3XQb4=";
       })
     ];
