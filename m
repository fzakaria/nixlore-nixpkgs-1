From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] cosmic-settings-daemon: update maintainers to COSMIC team
Date: Thu, 10 Apr 2025 19:40:29 +0000
Message-ID: <397791.patch.d215b790776e@nixpkgs.nixlore.dev>
In-Reply-To: <397791@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791/commits/d215b790776ecc0cb89bd00b226bf899d53121dd
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 1b0f3cebb46b..5f89008fb012 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -62,10 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Settings Daemon for the COSMIC Desktop Environment";
     mainProgram = "cosmic-settings-daemon";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [
-      nyabinary
-      drakon64
-    ];
+    maintainers = teams.cosmic.members;
     platforms = platforms.linux;
   };
 })
