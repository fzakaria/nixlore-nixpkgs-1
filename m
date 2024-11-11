From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luanti: add jk to maintainers list
Date: Mon, 11 Nov 2024 16:36:18 +0000
Message-ID: <355231.patch.3e67eb789b7a@nixpkgs.nixlore.dev>
In-Reply-To: <355231@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231/commits/3e67eb789b7ad0f7005d1afc676613527320a076
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luanti/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index b1ecde1e43dc..e370c28dc14c 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       fpletz
       fgaz
+      jk
     ];
     mainProgram = if buildClient then "luanti" else "luantiserver";
   };
