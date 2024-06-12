From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n8n: add maintainer gepbird
Date: Wed, 12 Jun 2024 12:18:07 +0000
Message-ID: <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
In-Reply-To: <319310@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310/commits/a0b3e63b7d8ca7b19c16e07ed61abe07c6f78491
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 17a9b849c2cb..8e0bb92906c8 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/n8n-io/n8n/releases/tag/${finalAttrs.src.rev}";
     maintainers = with maintainers; [
       freezeboy
+      gepbird
       k900
     ];
     license = licenses.sustainableUse;
