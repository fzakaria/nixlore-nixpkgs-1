From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgmatic: add meta.mainProgram
Date: Sun, 23 Feb 2025 08:05:04 +0000
Message-ID: <384454.patch.b364d0a33702@nixpkgs.nixlore.dev>
In-Reply-To: <384454@nixpkgs.nixlore.dev>
References: <384454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384454/commits/b364d0a337029c0b5d701bbb72d72ea6c22d3a9d
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgmatic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index 2a43a4295dfc..78897f233394 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -88,6 +88,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://torsion.org/borgmatic/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
+    mainProgram = "borgmatic";
     maintainers = with lib.maintainers; [
       imlonghao
       x123
