From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/bm/bmc-tools/package.nix
Date: Fri, 30 May 2025 17:06:44 +0000
Message-ID: <412421.patch.50de51ffa70d@nixpkgs.nixlore.dev>
In-Reply-To: <412421@nixpkgs.nixlore.dev>
References: <412421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412421/commits/50de51ffa70db3f30ae1ea211406460aa0a2a1b6
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/bm/bmc-tools/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bm/bmc-tools/package.nix b/pkgs/by-name/bm/bmc-tools/package.nix
index 063d5a589c81..9d081e12c881 100644
--- a/pkgs/by-name/bm/bmc-tools/package.nix
+++ b/pkgs/by-name/bm/bmc-tools/package.nix
@@ -28,7 +28,6 @@ python3.pkgs.buildPythonApplication {
     description = "RDP Bitmap Cache parser";
     homepage = "https://github.com/ANSSI-FR/bmc-tools";
     license = lib.licenses.cecill21;
-    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ mikehorn ];
     mainProgram = "bmc-tools";
   };
