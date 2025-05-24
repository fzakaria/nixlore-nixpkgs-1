From: "Liam Hupfer" <liam@hpfr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] guix: add hpfr to meta.maintainers
Date: Sat, 24 May 2025 07:05:41 +0000
Message-ID: <410422.patch.e3fa01d0e1ab@nixpkgs.nixlore.dev>
In-Reply-To: <410422@nixpkgs.nixlore.dev>
References: <410422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410422/commits/e3fa01d0e1abbc8bb48ad755b294ad731c558d8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19acb808050baf1ae26fc3f8f0ee2b263d45509e)
---
 pkgs/by-name/gu/guix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index 9e750cce8792..82a824e4e2d0 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -181,6 +181,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       cafkafk
       foo-dogsquared
+      hpfr
     ];
     platforms = platforms.linux;
   };
