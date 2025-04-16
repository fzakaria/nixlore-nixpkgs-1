From: "nydragon" <git@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: set meta.mainProgram
Date: Wed, 16 Apr 2025 10:47:43 +0000
Message-ID: <399165.patch.dc89331a4369@nixpkgs.nixlore.dev>
In-Reply-To: <399165@nixpkgs.nixlore.dev>
References: <399165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399165/commits/dc89331a4369e97efcdbce1dfa55da12bc4d27de
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing a warning during evaluation.
---
 pkgs/by-name/ta/tail-tray/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 4b502245a003..79fbf5a6b481 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     description = "Tray icon to manage Tailscale";
     homepage = "https://github.com/SneWs/tail-tray";
     changelog = "https://github.com/SneWs/tail-tray/releases/tag/${version}";
+    mainProgram = "tail-tray";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Svenum ];
     platforms = lib.platforms.linux;
