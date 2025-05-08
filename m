From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bicep: remove khaneliman maintainer
Date: Thu, 08 May 2025 19:41:48 +0000
Message-ID: <405341.patch.badff910d28f@nixpkgs.nixlore.dev>
In-Reply-To: <405341@nixpkgs.nixlore.dev>
References: <405341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405341/commits/badff910d28f22136e87994e45dce8d111b986cf
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't work with it anymore.
---
 pkgs/by-name/bi/bicep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 93b93e318cbd..0b87a3f4aa14 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -56,7 +56,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/Azure/bicep/";
     changelog = "https://github.com/Azure/bicep/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ khaneliman ];
+    maintainers = [ ];
     teams = [ lib.teams.stridtech ];
     mainProgram = "bicep";
   };
