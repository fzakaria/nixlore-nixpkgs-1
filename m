From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitstatus: drop maintainership
Date: Fri, 09 May 2025 03:49:22 +0000
Message-ID: <405466.patch.b65738195b41@nixpkgs.nixlore.dev>
In-Reply-To: <405466@nixpkgs.nixlore.dev>
References: <405466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405466/commits/b65738195b416cd92be6412e62f8f3e9e48ae816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index 6be2cb9f6f0f..a116407ca52a 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -128,7 +128,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [
       mmlb
-      hexa
       SuperSandro2000
     ];
     platforms = platforms.all;
