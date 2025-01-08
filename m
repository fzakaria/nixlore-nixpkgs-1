From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: fix `meta.mainProgram`
Date: Wed, 08 Jan 2025 22:51:04 +0000
Message-ID: <372237.patch.c8fd59894576@nixpkgs.nixlore.dev>
In-Reply-To: <372237@nixpkgs.nixlore.dev>
References: <372237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372237/commits/c8fd598945768848544adfe4554c2ecd90aa4fb0
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `limo` not `Limo`.
---
 pkgs/by-name/li/limo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index 43b172922488..372208d9c8b0 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "General purpose mod manager with support for the NexusMods API and LOOT";
     homepage = "https://github.com/limo-app/limo";
     license = lib.licenses.gpl3Plus;
-    mainProgram = "Limo";
+    mainProgram = "limo";
     maintainers = with lib.maintainers; [
       tomasajt
       MattSturgeon
