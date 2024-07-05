From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] chore(chromium-bin): replace maintainer with lrworth
Date: Fri, 05 Jul 2024 01:09:47 +0000
Message-ID: <324701.patch.d9a9a0677bf8@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/d9a9a0677bf8abce72bec5d5893aac0d1869c024
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index 9b9538ad352a..5450fcfbae59 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     platforms = builtins.attrNames specs;
     mainProgram = pname;
     maintainers = with lib.maintainers; [
-      michaelCTS
+      lrworth
     ];
     hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
