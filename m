From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] sonarr: add niklaskorz to maintainers
Date: Thu, 13 Feb 2025 19:04:35 +0000
Message-ID: <381838.patch.ad936481eda4@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/ad936481eda4bf2d3d7a1331356d722a7ddf4484
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e16a609fa71d4c8a5263e9d34f952b48b347fa69)
---
 pkgs/by-name/so/sonarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index da731ccd7626..d0b3293a494f 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -199,6 +199,7 @@ buildDotnetModule {
       fadenb
       purcell
       tie
+      niklaskorz
     ];
     mainProgram = "Sonarr";
     # platforms inherited from dotnet-sdk.
