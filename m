From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@ketarion.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix maintener typo.
Date: Sun, 30 Mar 2025 00:09:12 +0000
Message-ID: <394484.patch.58c642faaf26@nixpkgs.nixlore.dev>
In-Reply-To: <394484@nixpkgs.nixlore.dev>
References: <394484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394484/commits/58c642faaf26fc2ea5703f65eae35b1b86b0e3d5
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: guylamar2006 <guychronister@outlook.com>
---
 pkgs/by-name/ti/tidal-hifi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 1c834e0e1736..477ade633983 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       qbit
       spikespaz
-      QF0xB
+      qf0xb
     ];
     platforms = lib.platforms.linux;
     mainProgram = "tidal-hifi";
