From: "Leandro Emmanuel Reina Kiperman" <leandro@kip93.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: Add LDAP dependency
Date: Sun, 03 Mar 2024 13:56:27 +0000
Message-ID: <293018.patch.608e86249801@nixpkgs.nixlore.dev>
In-Reply-To: <293018@nixpkgs.nixlore.dev>
References: <293018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293018/commits/608e86249801477cd0486b3d8e792d6c4dec7997
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 397b9e76cfc4..c3f125261ca8 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -35,6 +35,7 @@ python.pkgs.buildPythonApplication rec {
     flask-limiter
     flask-login
     flask-principal
+    flask-simpleldap
     flask-wtf
     iso-639
     jsonschema
