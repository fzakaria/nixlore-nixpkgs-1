From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] godot: fix runHook typo
Date: Tue, 22 Apr 2025 18:24:05 +0000
Message-ID: <400897.patch.27afb70cd2d8@nixpkgs.nixlore.dev>
In-Reply-To: <400897@nixpkgs.nixlore.dev>
References: <400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400897/commits/27afb70cd2d8b41146309bb958045369c9b027c8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index bab845d6af5d..17c624b59e23 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -238,7 +238,7 @@ let
       ''
       + ''
         ln -s godot4${suffix} "$out"/bin/godot
-        runHook post Install
+        runHook postInstall
       '';
 
     # patching $debug can crash patchelf
