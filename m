From: "Victor Nawothnig" <Victor.Nawothnig+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-auth-ldap: add darwin to platforms
Date: Sun, 13 Oct 2024 07:10:32 +0000
Message-ID: <348203.patch.a946ccd8c948@nixpkgs.nixlore.dev>
In-Reply-To: <348203@nixpkgs.nixlore.dev>
References: <348203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348203/commits/a946ccd8c94831cdbba9575bf2bd0bd8159b1550
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-auth-ldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-auth-ldap/default.nix b/pkgs/development/python-modules/django-auth-ldap/default.nix
index 0abd5d344e41..2e688abdfb07 100644
--- a/pkgs/development/python-modules/django-auth-ldap/default.nix
+++ b/pkgs/development/python-modules/django-auth-ldap/default.nix
@@ -52,6 +52,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/django-auth-ldap/django-auth-ldap";
     license = licenses.bsd2;
     maintainers = with maintainers; [ mmai ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
