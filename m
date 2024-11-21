From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] n8n: drop maintainer freezeboy
Date: Thu, 21 Nov 2024 13:35:11 +0000
Message-ID: <357906.patch.7ab40491a31b@nixpkgs.nixlore.dev>
In-Reply-To: <357906@nixpkgs.nixlore.dev>
References: <357906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357906/commits/7ab40491a31bb80570ade65c7bc3fb56504291ea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64204e1dbbf261c61278d674e434ec852eb06bb2)
---
 pkgs/by-name/n8/n8n/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 00df6946c213..d07b86b0534b 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -98,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://n8n.io";
     changelog = "https://github.com/n8n-io/n8n/releases/tag/${finalAttrs.src.rev}";
     maintainers = with maintainers; [
-      freezeboy
       gepbird
     ];
     license = licenses.sustainableUse;
