From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] artalk: add changelog refer link
Date: Thu, 30 May 2024 13:24:41 +0000
Message-ID: <315892.patch.15029ad5c085@nixpkgs.nixlore.dev>
In-Reply-To: <315892@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892/commits/15029ad5c08593f400d7f60b4a6c3926137cb0b0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index a0c9f3ae6cd5..98afb5672adc 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -61,6 +61,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Self-hosted comment system";
     homepage = "https://github.com/ArtalkJS/Artalk";
+    changelog = "https://github.com/ArtalkJS/Artalk/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ moraxyc ];
     mainProgram = "artalk";
