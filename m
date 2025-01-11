From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gruvbox-plus-icons: add myself as maintainer
Date: Sat, 11 Jan 2025 13:06:45 +0000
Message-ID: <372925.patch.add1aa21ff81@nixpkgs.nixlore.dev>
In-Reply-To: <372925@nixpkgs.nixlore.dev>
References: <372925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372925/commits/add1aa21ff815cebc30c28e586edc3b81f7c587a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruvbox-plus-icons/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index 1716e3e9fdec..15527d5a3b71 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -51,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       eureka-cpu
+      Gliczy
     ];
   };
 })
