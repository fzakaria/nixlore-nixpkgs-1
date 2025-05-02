From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] godot: add superherointj as maintainer
Date: Fri, 02 May 2025 15:13:30 +0000
Message-ID: <403649.patch.4f6916c590a5@nixpkgs.nixlore.dev>
In-Reply-To: <403649@nixpkgs.nixlore.dev>
References: <403649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403649/commits/4f6916c590a511d724ece3685114e4c39e458984
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index bab845d6af5d..f77617b21945 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -384,6 +384,7 @@ let
       maintainers = with lib.maintainers; [
         shiryel
         corngood
+        superherointj
       ];
       mainProgram = "godot4${suffix}";
     };
