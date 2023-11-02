From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handbrake: add `mainProgram`
Date: Thu, 02 Nov 2023 08:21:02 +0000
Message-ID: <264970.patch.5d700d9d4e71@nixpkgs.nixlore.dev>
In-Reply-To: <264970@nixpkgs.nixlore.dev>
References: <264970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264970/commits/5d700d9d4e7117d67edb38f7d66ea7e669be986e
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 483d165f947b..63f205538898 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -292,6 +292,7 @@ let
         GTK GUI - `ghb`
       '';
       license = licenses.gpl2Only;
+      mainProgram = "ghb";
       maintainers = with maintainers; [ Anton-Latukha wmertens ];
       platforms = with platforms; unix;
       broken = stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13";
