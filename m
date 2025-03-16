From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] legcord: add nyabinary as maintainer
Date: Sun, 16 Mar 2025 22:45:04 +0000
Message-ID: <390517.patch.4d50cf24f264@nixpkgs.nixlore.dev>
In-Reply-To: <390517@nixpkgs.nixlore.dev>
References: <390517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390517/commits/4d50cf24f2649f2000dc5a6616cbf8f15b8ea09c
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legcord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index 39170d3ed8a4..2bfd59135d5b 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       wrmilling
       water-sucks
+      nyabinary
     ];
     platforms = [
       "x86_64-linux"
