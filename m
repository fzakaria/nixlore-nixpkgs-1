From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] app2unit: also symlink new app2unit-term
Date: Mon, 09 Jun 2025 17:18:19 +0000
Message-ID: <415367.patch.7b4b28ae2e0f@nixpkgs.nixlore.dev>
In-Reply-To: <415367@nixpkgs.nixlore.dev>
References: <415367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415367/commits/7b4b28ae2e0f3a3c72e5e94769d2d95dd4970566
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app2unit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index 66aa586a14dc..776d1940e4c1 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -18,6 +18,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     install -Dt $out/bin app2unit
     ln -s $out/bin/app2unit $out/bin/app2unit-open
+    ln -s $out/bin/app2unit $out/bin/app2unit-term
   '';
 
   dontPatchShebangs = true;
