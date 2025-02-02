From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] teleport: Add juliusfreudenberger as maintainer
Date: Sun, 02 Feb 2025 20:45:13 +0000
Message-ID: <378929.patch.ff37eecd0a50@nixpkgs.nixlore.dev>
In-Reply-To: <378929@nixpkgs.nixlore.dev>
References: <378929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378929/commits/ff37eecd0a5063803db97bd53b4463be09589e93
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a963a8727306bd274d589229e777ed2363dffb90)
---
 pkgs/servers/teleport/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 5c5f6dfbd29b..1d0ad7006b29 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -244,6 +244,7 @@ buildGoModule rec {
       tomberek
       freezeboy
       techknowlogick
+      juliusfreudenberger
     ];
     platforms = platforms.unix;
     # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
