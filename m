From: "Wietse de Vries" <wietsedvries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: add jsonschema dependency
Date: Fri, 12 Jul 2024 15:15:19 +0000
Message-ID: <326583.patch.1deafc47c9e8@nixpkgs.nixlore.dev>
In-Reply-To: <326583@nixpkgs.nixlore.dev>
References: <326583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326583/commits/1deafc47c9e88dd76d2a3a2e1df52b7e93517cfa
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index b2045d0570a3..75da25427c3b 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -36,6 +36,7 @@ python.pkgs.buildPythonApplication rec {
     flask-principal
     flask-wtf
     iso-639
+    jsonschema
     lxml
     pypdf
     python-magic
