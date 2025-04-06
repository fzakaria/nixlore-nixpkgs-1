From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] u-config: add marcin-serwin as a maintainer
Date: Sun, 06 Apr 2025 18:23:13 +0000
Message-ID: <396618.patch.55b47dd1c34f@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/55b47dd1c34f82c561129218773fa12c8a506ec5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 710480e34185..7efd4c79fb60 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (
       license = lib.licenses.unlicense;
       maintainers = with lib.maintainers; [
         sigmanificient
+        marcin-serwin
         mvs
       ];
       platforms = lib.platforms.all;
