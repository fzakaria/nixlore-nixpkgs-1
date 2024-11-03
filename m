From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bottles: add Gliczy as maintainer
Date: Sun, 03 Nov 2024 21:08:03 +0000
Message-ID: <353501.patch.e87c4e37493b@nixpkgs.nixlore.dev>
In-Reply-To: <353501@nixpkgs.nixlore.dev>
References: <353501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353501/commits/e87c4e37493bf4bff74545a6e8f70726205f9c17
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 8525f99dfdec..69dccd4ae7f9 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -112,6 +112,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       psydvl
       shamilton
+      Gliczy
     ];
     platforms = lib.platforms.linux;
     mainProgram = "bottles";
