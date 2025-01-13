From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mount-zip: add progrm_jarvis as maintainer
Date: Mon, 13 Jan 2025 02:17:45 +0000
Message-ID: <373348.patch.19f32b1d85f9@nixpkgs.nixlore.dev>
In-Reply-To: <373348@nixpkgs.nixlore.dev>
References: <373348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373348/commits/19f32b1d85f921be9b273ba9848e7f4a01ab322e
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mount-zip/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mount-zip/package.nix b/pkgs/by-name/mo/mount-zip/package.nix
index 76e7c9ae7041..734f02bf410f 100644
--- a/pkgs/by-name/mo/mount-zip/package.nix
+++ b/pkgs/by-name/mo/mount-zip/package.nix
@@ -46,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
       This project is a fork of fuse-zip.
     '';
     license = licenses.gpl3;
-    maintainers = with maintainers; [ arti5an ];
+    maintainers = with maintainers; [
+      arti5an
+      progrm_jarvis
+    ];
     platforms = platforms.linux;
     mainProgram = "mount-zip";
   };
