From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] team-list: create sdl team
Date: Fri, 03 May 2024 03:48:20 +0000
Message-ID: <308701.patch.0c94f213bff7@nixpkgs.nixlore.dev>
In-Reply-To: <308701@nixpkgs.nixlore.dev>
References: <308701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308701/commits/0c94f213bff760b9d742b351d5f306af0a3ef667
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A team dedicated to track SDL libraries.
---
 maintainers/team-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 96ab9d94a169..39253ef0d557 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -931,6 +931,12 @@ with lib.maintainers; {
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
