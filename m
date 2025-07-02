From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sparrow: add msgilligan as maintainer
Date: Wed, 02 Jul 2025 19:23:39 +0000
Message-ID: <421885.patch.c22ce0864e21@nixpkgs.nixlore.dev>
In-Reply-To: <421885@nixpkgs.nixlore.dev>
References: <421885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421885/commits/c22ce0864e21fefe562821e72ea003d1e0ada9d9
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparrow/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 11a8fd7dcd92..34bce0a244d6 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -291,6 +291,7 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       emmanuelrosa
+      msgilligan
       _1000101
     ];
     platforms = [ "x86_64-linux" ];
