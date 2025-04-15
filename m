From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] `nixos/uwsm`: add `magic_rb` as maintainer
Date: Tue, 15 Apr 2025 09:18:04 +0000
Message-ID: <398809.patch.069f88a655f7@nixpkgs.nixlore.dev>
In-Reply-To: <398809@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809/commits/069f88a655f76e358cd306c7e88d3730a1daa1d6
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/uwsm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 3503dc6769fa..6b65f292f355 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -143,5 +143,6 @@ in
   meta.maintainers = with lib.maintainers; [
     johnrtitor
     kai-tub
+    magic_rb
   ];
 }
