From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nexusmods-app: add MattSturgeon to maintainers
Date: Mon, 10 Jun 2024 06:00:46 +0000
Message-ID: <318704.patch.32697736a05e@nixpkgs.nixlore.dev>
In-Reply-To: <318704@nixpkgs.nixlore.dev>
References: <318704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318704/commits/32697736a05eafd56eea88c9f3d82fb5526d8fe4
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusmods-app/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index dcf9de9675eb..c331fad8a7f9 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -113,7 +113,10 @@ buildDotnetModule rec {
     homepage = "https://github.com/Nexus-Mods/NexusMods.App";
     changelog = "https://github.com/Nexus-Mods/NexusMods.App/releases/tag/${src.rev}";
     license = [ lib.licenses.gpl3Plus ];
-    maintainers = [ lib.maintainers.l0b0 ];
+    maintainers = with lib.maintainers; [
+      l0b0
+      MattSturgeon
+    ];
     platforms = lib.platforms.linux;
   };
 }
