From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-lpmd: limit platforms to only x86_64-linux
Date: Fri, 11 Dec 2026 03:49:49 +0000
Message-ID: <600612.patch.cdcbb9adcbff@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/cdcbb9adcbff2a34cc6437182275a2d74d8f8093
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211034949.81u6Xz6pw56wWtBJkwkV3sYysMj4oEKbxkEmMLb6PWo@z>

---
 pkgs/by-name/in/intel-lpmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index 026df11167b7..dbc77518cce0 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       power-efficient CPUs and disabling the rest, and restores the system from
       Low Power Mode by activating all CPUs.
     '';
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.merrkry ];
     mainProgram = "intel_lpmd";
