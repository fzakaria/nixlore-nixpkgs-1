From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kstars: add returntoreality to maintainers
Date: Tue, 14 Jan 2025 10:26:42 +0000
Message-ID: <373694.patch.f34731eeb978@nixpkgs.nixlore.dev>
In-Reply-To: <373694@nixpkgs.nixlore.dev>
References: <373694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373694/commits/f34731eeb97859e8fb3a1e022f19ac2cd2d5f71c
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kstars/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index a97b80d37b56..77683702d044 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       timput
       hjones2199
+      returntoreality
     ];
   };
 })
