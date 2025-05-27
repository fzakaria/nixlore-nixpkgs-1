From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libkkc: mark broken
Date: Tue, 27 May 2025 03:09:03 +0000
Message-ID: <411283.patch.374e88c2bc1b@nixpkgs.nixlore.dev>
In-Reply-To: <411283@nixpkgs.nixlore.dev>
References: <411283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411283/commits/374e88c2bc1b68ef7e0deeba07718eea8db10981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkkc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libkkc/package.nix b/pkgs/by-name/li/libkkc/package.nix
index a329b39739de..5184abc5333c 100644
--- a/pkgs/by-name/li/libkkc/package.nix
+++ b/pkgs/by-name/li/libkkc/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "Japanese Kana Kanji conversion input method library";
     homepage = "https://github.com/ueno/libkkc";
     license = licenses.gpl3Plus;
