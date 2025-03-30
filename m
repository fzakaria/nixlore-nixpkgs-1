From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tidal-hifi: Add QF0xB to maintainers
Date: Sun, 30 Mar 2025 00:09:11 +0000
Message-ID: <394484.patch.08d59b28116a@nixpkgs.nixlore.dev>
In-Reply-To: <394484@nixpkgs.nixlore.dev>
References: <394484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394484/commits/08d59b28116a1888b08b0c89f44a14fa0fce268f
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 236af0e80b92..1c834e0e1736 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -132,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       qbit
       spikespaz
+      QF0xB
     ];
     platforms = lib.platforms.linux;
     mainProgram = "tidal-hifi";
