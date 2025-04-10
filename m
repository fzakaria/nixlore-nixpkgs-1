From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: fix maintainers
Date: Thu, 10 Apr 2025 08:38:59 +0000
Message-ID: <397619.patch.57c4b0c0d2de@nixpkgs.nixlore.dev>
In-Reply-To: <397619@nixpkgs.nixlore.dev>
References: <397619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397619/commits/57c4b0c0d2de4dd7d3fcd1d4c30e2d0fdc53add1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index c1f3d027e7b4..37255829871d 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -118,7 +118,7 @@ buildNpmPackage rec {
         rcoeurjoly
         amerino
       ]
-      ++ [ lib.teams.ngi ];
+      ++ lib.teams.ngi.members;
     mainProgram = "icestudio";
     platforms = lib.platforms.linux;
   };
