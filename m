From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upscayl: add darwin maintainer
Date: Fri, 10 Jan 2025 13:52:44 +0000
Message-ID: <372657.patch.26a955e815e9@nixpkgs.nixlore.dev>
In-Reply-To: <372657@nixpkgs.nixlore.dev>
References: <372657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372657/commits/26a955e815e997af5e34e27deac4ce9b187cc45e
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upscayl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/up/upscayl/package.nix b/pkgs/by-name/up/upscayl/package.nix
index 537f1dbd8bbe..9b12bf4a5245 100644
--- a/pkgs/by-name/up/upscayl/package.nix
+++ b/pkgs/by-name/up/upscayl/package.nix
@@ -24,6 +24,7 @@ let
     homepage = "https://upscayl.github.io/";
     maintainers = with lib.maintainers; [
       icy-thought
+      matteopacini
     ];
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
