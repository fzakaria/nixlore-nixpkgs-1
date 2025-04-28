From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: working build for aarch64-linux
Date: Mon, 28 Apr 2025 06:31:38 +0000
Message-ID: <402449.patch.031e07d67182@nixpkgs.nixlore.dev>
In-Reply-To: <402449@nixpkgs.nixlore.dev>
References: <402449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402449/commits/031e07d6718289728c1fb93a5a53d585f2bcdac6
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 8c9db044107b..2ce3996a482d 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -59,7 +59,7 @@ buildNpmPackage rec {
       $out/share/applications \
       $out/share/icons/hicolor/512x512/apps
 
-    readonly dist=release/linux-unpacked
+    readonly dist=release/*-unpacked
 
     cp -a $dist/resources $out/share/${pname}
 
