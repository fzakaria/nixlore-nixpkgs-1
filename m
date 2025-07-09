From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] style: Format on save vscodium
Date: Wed, 09 Jul 2025 06:42:49 +0000
Message-ID: <423710.patch.9fb02f16341b@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/9fb02f16341bea339de31db6e18b3d2cfd3fa0db
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index e5113a5650df..ca3f38bc00f9 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -19,7 +19,11 @@ stdenv.mkDerivation rec {
     description = "Eclipse Theia is a cloud & desktop IDE framework implemented in TypeScript";
     homepage = "https://github.com/eclipse-theia/theia";
     changelog = "https://github.com/eclipse-theia/theia/blob/${src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [ mit gpl2Only epl20 ];
+    license = with lib.licenses; [
+      mit
+      gpl2Only
+      epl20
+    ];
     maintainers = with lib.maintainers; [ ];
     mainProgram = "theia";
     platforms = lib.platforms.all;
