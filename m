From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] kryptor: add maintainer gepbird
Date: Mon, 09 Dec 2024 16:18:18 +0000
Message-ID: <363629.patch.e7b93f44dcf6@nixpkgs.nixlore.dev>
In-Reply-To: <363629@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629/commits/e7b93f44dcf60df7d133549dc43e09696709c3eb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index 798bae1b4b45..8efa4a144654 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -40,6 +40,7 @@ buildDotnetModule rec {
     mainProgram = "kryptor";
     maintainers = with lib.maintainers; [
       arthsmn
+      gepbird
     ];
     platforms = lib.platforms.all;
   };
