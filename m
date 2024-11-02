From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godot_4: add corngood as maintainer
Date: Sat, 02 Nov 2024 23:15:09 +0000
Message-ID: <353242.patch.f73d108d2ead@nixpkgs.nixlore.dev>
In-Reply-To: <353242@nixpkgs.nixlore.dev>
References: <353242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353242/commits/f73d108d2ead48284c1677a24c1d8a85d9299ca8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index f98224659f8e..64267cd63218 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -232,6 +232,7 @@ let
       ] ++ lib.optional (!withMono) "i686-linux";
       maintainers = with lib.maintainers; [
         shiryel
+        corngood
       ];
       mainProgram = "godot4${suffix}";
     };
