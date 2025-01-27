From: "Guillaume Nanty" <7790572+KongrooParadox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprutils: 0.3.3 -> 0.5.0
Date: Mon, 27 Jan 2025 21:32:09 +0000
Message-ID: <377413.patch.48c81b909c65@nixpkgs.nixlore.dev>
In-Reply-To: <377413@nixpkgs.nixlore.dev>
References: <377413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377413/commits/48c81b909c659e82f6bf2afa7e5f273738f5530c
X-GitHub-Login: KongrooParadox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hyprwm/hyprutils/releases/tag/v0.5.0
---
 pkgs/by-name/hy/hyprutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprutils/package.nix b/pkgs/by-name/hy/hyprutils/package.nix
index dec697da74fd..ab661f982ec1 100644
--- a/pkgs/by-name/hy/hyprutils/package.nix
+++ b/pkgs/by-name/hy/hyprutils/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprutils";
-  version = "0.3.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1LimBKvDpBbeX+qW7T240WEyw+DBVpDotZB4JYm8Aps=";
+    hash = "sha256-TfFS0HCEJh63Kahrkp1h9hVDMdLU8a37Zz+IFucxyfA=";
   };
 
   nativeBuildInputs = [
