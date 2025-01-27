From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] qtwirediff: mark broken
Date: Mon, 27 Jan 2025 21:49:56 +0000
Message-ID: <377415.patch.dfb186a9aa91@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/dfb186a9aa9103065ec825db73b2c20cb29b1bf9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/qtwirediff/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/qtwirediff/default.nix b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
index e1ab359298f0..ba42abae84c8 100644
--- a/pkgs/applications/networking/sniffers/qtwirediff/default.nix
+++ b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
@@ -57,5 +57,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/aaptel/qtwirediff";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    # error: assignment of member 'trivial' in read-only object
+    broken = true;
   };
 }
