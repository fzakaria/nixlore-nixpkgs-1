From: "Tawsif Hossain Shafi" <thshafi170@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] waydroid-helper: add `bash` to the `buildInputs`
Date: Thu, 29 May 2025 09:35:19 +0000
Message-ID: <412027.patch.7bb2188eb4ce@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027/commits/7bb2188eb4ce32a5182670b43656fae29acfd4c1
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 4f6ca0793b18..27e870d93aba 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -63,6 +63,7 @@ python3Packages.buildPythonApplication rec {
     libxml2
     libadwaita
     dbus
+    bash
     systemd
   ];
 
