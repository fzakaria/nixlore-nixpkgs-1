From: "Liam Hupfer" <liam@hpfr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] guix: add hpfr to meta.maintainers
Date: Sun, 18 May 2025 23:55:04 +0000
Message-ID: <408558.patch.19acb808050b@nixpkgs.nixlore.dev>
In-Reply-To: <408558@nixpkgs.nixlore.dev>
References: <408558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408558/commits/19acb808050baf1ae26fc3f8f0ee2b263d45509e
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
