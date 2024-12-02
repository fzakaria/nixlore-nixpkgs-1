From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wasabibackend: add changelog and mainProgram
Date: Mon, 02 Dec 2024 21:51:45 +0000
Message-ID: <361232.patch.216707af62de@nixpkgs.nixlore.dev>
In-Reply-To: <361232@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232/commits/216707af62de56b90fa30f05ef87907a3ae3284d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabibackend/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
index c5f29fed327b..a796cdadcacd 100644
--- a/pkgs/by-name/wa/wasabibackend/package.nix
+++ b/pkgs/by-name/wa/wasabibackend/package.nix
@@ -50,9 +50,11 @@ buildDotnetModule rec {
   };
 
   meta = {
+    changelog = "https://github.com/WalletWasabi/WalletWasabi/releases/tag/${src.tag}";
     description = "Backend for the Wasabi Wallet";
     homepage = "https://wasabiwallet.io/";
     license = lib.licenses.mit;
+    mainProgram = "WasabiBackend";
     maintainers = with lib.maintainers; [
       mmahut
     ];
