From: "Vlad Petrov" <oss@ejiek.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kirsch: 0.5.0 -> 0.6.0
Date: Fri, 14 Mar 2025 16:42:30 +0000
Message-ID: <389868.patch.c9bd365a2737@nixpkgs.nixlore.dev>
In-Reply-To: <389868@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868/commits/c9bd365a273720edc68deaa55287990984de8c92
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirsch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
index 028bcc83870a..02234f7c1a2d 100644
--- a/pkgs/by-name/ki/kirsch/package.nix
+++ b/pkgs/by-name/ki/kirsch/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kirsch";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchzip {
     url = "https://github.com/molarmanful/kirsch/releases/download/v${finalAttrs.version}/kirsch-release_v${finalAttrs.version}.zip";
-    hash = "sha256-0wqPFb2pJL94ktGwC7LtY63BDg1XFqKuQeKCAr4Xakc=";
+    hash = "sha256-rytN6FrT2JzwqS2otlg4nXUNCsO84pYtV+LEB8U8ZBE=";
   };
 
   nativeBuildInputs = [ xorg.mkfontscale ];
