From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/71] monado: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:57 +0000
Message-ID: <306172.patch.a1b6078ad453@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/a1b6078ad45342534511a187b778838d3015036e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monado/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 6f420f497e33..2900fc0ecfba 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXrandr
     onnxruntime
-    opencv4
+    (lib.getOutput "cxxdev" opencv4)
     openhmd
     openvr
     orc
