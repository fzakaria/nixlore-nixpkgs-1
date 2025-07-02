From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: remove matteopacini as maintainer
Date: Wed, 02 Jul 2025 20:46:17 +0000
Message-ID: <421907.patch.60e28e5f6279@nixpkgs.nixlore.dev>
In-Reply-To: <421907@nixpkgs.nixlore.dev>
References: <421907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421907/commits/60e28e5f6279e19aba07129e5458ce724578645a
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 3141c48afca0..f4ad906c56d8 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -12,7 +12,6 @@ let
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       d4ilyrun
-      matteopacini
     ];
     mainProgram = "miru";
 
