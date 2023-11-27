From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: add meta.mainProgram
Date: Mon, 27 Nov 2023 12:28:22 +0000
Message-ID: <270406.patch.a9cc794814ba@nixpkgs.nixlore.dev>
In-Reply-To: <270406@nixpkgs.nixlore.dev>
References: <270406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270406/commits/a9cc794814bad77d92498511f200f605805a1bbf
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wpaperd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/wayland/wpaperd/default.nix b/pkgs/tools/wayland/wpaperd/default.nix
index 76a9bd5e24dd..034f7953aedc 100644
--- a/pkgs/tools/wayland/wpaperd/default.nix
+++ b/pkgs/tools/wayland/wpaperd/default.nix
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/danyspin97/wpaperd";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    mainProgram = "wpaperd";
     maintainers = with maintainers; [ DPDmancul ];
   };
 }
