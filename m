From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kstars: add returntoreality to maintainers
Date: Mon, 13 Jan 2025 23:48:35 +0000
Message-ID: <373588.patch.1dd2c1c9d518@nixpkgs.nixlore.dev>
In-Reply-To: <373588@nixpkgs.nixlore.dev>
References: <373588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373588/commits/1dd2c1c9d518a972d92d38316263673f4f14bfbb
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kstars/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 4c50167e7f3f..96f0c7abdf28 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       timput
       hjones2199
+      returntoreality
     ];
   };
 })
