From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.koi: 0.4 -> 0.5.1
Date: Mon, 16 Jun 2025 14:41:26 +0000
Message-ID: <417259.patch.785f27ea909a@nixpkgs.nixlore.dev>
In-Reply-To: <417259@nixpkgs.nixlore.dev>
References: <417259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417259/commits/785f27ea909a79fab0c21dea68309848da7ef14b
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/baduhai/Koi/releases/tag/0.5.1
- https://github.com/baduhai/Koi/releases/tag/0.5
---
 pkgs/kde/third-party/koi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
index 787abe7e8a30..9e1bfd3d62de 100644
--- a/pkgs/kde/third-party/koi/default.nix
+++ b/pkgs/kde/third-party/koi/default.nix
@@ -10,17 +10,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "koi";
-  version = "0.4";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "baduhai";
     repo = "Koi";
     tag = finalAttrs.version;
-    hash = "sha256-ip7e/Sz/l5UiTFUTLJPorPO7NltE2Isij2MCmvHZV40=";
+    hash = "sha256-fXLGlq41Qwdp0cYJcNqPlYnlpVXsZk0imYxP7Bgdcvw=";
   };
 
-  # See https://github.com/baduhai/Koi/blob/master/development/Nix%20OS/dev.nix
-  sourceRoot = "${finalAttrs.src.name}/src";
   nativeBuildInputs = [
     cmake
     wrapQtAppsHook
