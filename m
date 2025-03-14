From: "Vlad Petrov" <oss@ejiek.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kirsch: 0.3.4 -> 0.5.0
Date: Fri, 14 Mar 2025 16:42:29 +0000
Message-ID: <389868.patch.1aa8829ed28f@nixpkgs.nixlore.dev>
In-Reply-To: <389868@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868/commits/1aa8829ed28fb52563326703b59c63b05b20ea2d
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirsch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
index 36d7463f40a9..028bcc83870a 100644
--- a/pkgs/by-name/ki/kirsch/package.nix
+++ b/pkgs/by-name/ki/kirsch/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kirsch";
-  version = "0.3.4";
+  version = "0.5.0";
 
   src = fetchzip {
     url = "https://github.com/molarmanful/kirsch/releases/download/v${finalAttrs.version}/kirsch-release_v${finalAttrs.version}.zip";
-    hash = "sha256-9B5YJLAZRPs+IuIjUwSG96pbeHL/aWnKUgCeWxVp8j8=";
+    hash = "sha256-0wqPFb2pJL94ktGwC7LtY63BDg1XFqKuQeKCAr4Xakc=";
   };
 
   nativeBuildInputs = [ xorg.mkfontscale ];
