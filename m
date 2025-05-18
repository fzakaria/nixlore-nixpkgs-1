From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlroff: mark as broken
Date: Sun, 18 May 2025 13:22:36 +0000
Message-ID: <408385.patch.149c1fc570c5@nixpkgs.nixlore.dev>
In-Reply-To: <408385@nixpkgs.nixlore.dev>
References: <408385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408385/commits/149c1fc570c5f7f269c167aaf47f3a6426be4090
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlroff/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmlroff/package.nix b/pkgs/by-name/xm/xmlroff/package.nix
index bfa6a4578ffc..62e43e0f2bb2 100644
--- a/pkgs/by-name/xm/xmlroff/package.nix
+++ b/pkgs/by-name/xm/xmlroff/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "XSL Formatter";
     homepage = "http://xmlroff.org/";
     platforms = platforms.unix;
