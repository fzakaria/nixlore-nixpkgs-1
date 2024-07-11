From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/kr/kryptor/package.nix
Date: Thu, 11 Jul 2024 15:17:46 +0000
Message-ID: <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
In-Reply-To: <326334@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334/commits/141645cb5f04f16616792f1a95c345906085a8ef
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index f325d0d27654..15029ab22e0c 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -23,7 +23,7 @@ buildDotnetModule rec {
 
   meta = {
     changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
-    description = "A simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";
+    description = "Simple, modern, and secure encryption and signing tool that aims to be a better version of age and Minisign";
     homepage = "https://github.com/samuel-lucas6/Kryptor";
     license = lib.licenses.gpl3Only;
     mainProgram = "kryptor";
