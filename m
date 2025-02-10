From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2o: add mainProgram
Date: Mon, 10 Feb 2025 08:16:42 +0000
Message-ID: <380836.patch.10ac6580d0b9@nixpkgs.nixlore.dev>
In-Reply-To: <380836@nixpkgs.nixlore.dev>
References: <380836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380836/commits/10ac6580d0b9786dba029e0fde8452fdf849c668
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index b5b838945881..c1f29fc62e27 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       toastal
       thoughtpolice
     ];
+    mainProgram = "h2o";
     platforms = platforms.linux;
   };
 })
