From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gzdoom: add myself as maintainer
Date: Thu, 12 Sep 2024 21:12:53 +0000
Message-ID: <341447.patch.6c31bc6af8ba@nixpkgs.nixlore.dev>
In-Reply-To: <341447@nixpkgs.nixlore.dev>
References: <341447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341447/commits/6c31bc6af8ba2d0bb2a3eb68ddaa4c15cea834f2
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index 50b49ddab8bc..1856d479426d 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       azahi
       lassulus
+      Gliczy
     ];
   };
 }
