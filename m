From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lock-fancy-rapid: add meta.mainProgram
Date: Mon, 11 Nov 2024 10:30:54 +0000
Message-ID: <355172.patch.930b1cc3ecc8@nixpkgs.nixlore.dev>
In-Reply-To: <355172@nixpkgs.nixlore.dev>
References: <355172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355172/commits/930b1cc3ecc85db1cd2b2bbb9049b1fdb1a7401d
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock-fancy-rapid.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix b/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
index 654841c7ffce..84b1800b1f9d 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation {
     description = "Faster implementation of i3lock-fancy";
     homepage = "https://github.com/yvbbrjdr/i3lock-fancy-rapid";
     maintainers = with maintainers; [ nickhu ];
+    mainProgram = "i3lock-fancy-rapid";
     license = licenses.bsd3;
     platforms = platforms.linux;
   };
