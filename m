From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sonarr: add niklaskorz to maintainers
Date: Fri, 07 Feb 2025 09:56:46 +0000
Message-ID: <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045/commits/e16a609fa71d4c8a5263e9d34f952b48b347fa69
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
