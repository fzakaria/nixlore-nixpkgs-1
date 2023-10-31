From: "Acid Bong" <acidbong@cock.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/direnv: fix typo
Date: Tue, 31 Oct 2023 10:10:37 +0000
Message-ID: <264562.patch.e7d95c440bef@nixpkgs.nixlore.dev>
In-Reply-To: <264562@nixpkgs.nixlore.dev>
References: <264562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264562/commits/e7d95c440bef39148730a199ee2b759cf15b5368
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 77a6568e73b8..2566fa7699bb 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -54,7 +54,7 @@ in {
   };
 
   imports = [
-    (lib.mkRemovedOptionModule ["programs" "direnv" "persistDerivations"] "persistDerivations was removed as it is on longer necessary")
+    (lib.mkRemovedOptionModule ["programs" "direnv" "persistDerivations"] "persistDerivations was removed as it is no longer necessary")
   ];
 
   config = lib.mkIf cfg.enable {
