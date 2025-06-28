From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libquotient: maintainers: drop colemickens
Date: Sat, 28 Jun 2025 04:05:08 +0000
Message-ID: <420686.patch.cf246f5fa03a@nixpkgs.nixlore.dev>
In-Reply-To: <420686@nixpkgs.nixlore.dev>
References: <420686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420686/commits/cf246f5fa03a22e60b0e0c60a03a7d937bdb5e88
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libquotient/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix
index 7964b19391bb..156375d8a2da 100644
--- a/pkgs/development/libraries/libquotient/default.nix
+++ b/pkgs/development/libraries/libquotient/default.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation rec {
     homepage = "https://quotient-im.github.io/libQuotient/";
     license = licenses.lgpl21;
     maintainers = with maintainers; [
-      colemickens
       matthiasbeyer
     ];
   };
