From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dirdiff: drop khumba from maintainers
Date: Tue, 17 Dec 2024 06:44:10 +0000
Message-ID: <365789.patch.a828e5ed42b8@nixpkgs.nixlore.dev>
In-Reply-To: <365789@nixpkgs.nixlore.dev>
References: <365789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365789/commits/a828e5ed42b88277ac9636e9470dd0cff110f64b
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirdiff/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/di/dirdiff/package.nix b/pkgs/by-name/di/dirdiff/package.nix
index 0fd816a12bc4..d49b82741c85 100644
--- a/pkgs/by-name/di/dirdiff/package.nix
+++ b/pkgs/by-name/di/dirdiff/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.samba.org/ftp/paulus/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ khumba ];
     platforms = platforms.unix;
   };
 }
