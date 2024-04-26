From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: create sdl team
Date: Fri, 26 Apr 2024 22:22:19 +0000
Message-ID: <307078.patch.a87019665135@nixpkgs.nixlore.dev>
In-Reply-To: <307078@nixpkgs.nixlore.dev>
References: <307078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307078/commits/a8701966513581988053263be4dd4eff17106fb3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A team dedicated to track SDL libraries.
---
 maintainers/team-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 08aa297a7c10..8141df0fe1a5 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -929,6 +929,12 @@ with lib.maintainers; {
     shortName = "SageMath";
   };
 
+  sdl = {
+    members = [ ];
+    scope = "Maintain SDL libraries.";
+    shortName = "SDL";
+  };
+
   sphinx = {
     members = [ ];
     scope = "Maintain Sphinx related packages.";
