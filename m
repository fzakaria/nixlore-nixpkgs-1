From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/team-list: establish the Darwin team
Date: Sun, 13 Oct 2024 02:22:48 +0000
Message-ID: <348183.patch.9d57f685b0cc@nixpkgs.nixlore.dev>
In-Reply-To: <348183@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183/commits/9d57f685b0ccc0e6851d517ffb851522fcd21a7c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 82144003e74b..95804a88dc27 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -198,8 +198,8 @@ with lib.maintainers;
       reckenrode
       toonn
     ];
-    githubTeams = [ "darwin-maintainers" ];
-    scope = "Maintain Darwin compatibility of packages and Darwin-only packages.";
+    githubTeams = [ "darwin-core" ];
+    scope = "Maintain core platform support and packages for macOS and other Apple platforms.";
     shortName = "Darwin";
     enableFeatureFreezePing = true;
   };
