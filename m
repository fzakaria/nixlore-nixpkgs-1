From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gebaar-libinput: maintainers: drop colemickens
Date: Sat, 28 Jun 2025 04:05:07 +0000
Message-ID: <420686.patch.f06370039b36@nixpkgs.nixlore.dev>
In-Reply-To: <420686@nixpkgs.nixlore.dev>
References: <420686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420686/commits/f06370039b36a9e813e59aed379cbc84014078a5
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gebaar-libinput/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ge/gebaar-libinput/package.nix b/pkgs/by-name/ge/gebaar-libinput/package.nix
index cba94577b938..1372c980a32d 100644
--- a/pkgs/by-name/ge/gebaar-libinput/package.nix
+++ b/pkgs/by-name/ge/gebaar-libinput/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      colemickens
       lovesegfault
     ];
   };
