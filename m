From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cyclonedx-python: add cyberus team as maintainer
Date: Tue, 30 Jul 2024 10:40:05 +0000
Message-ID: <331059.patch.7237f14f6cd2@nixpkgs.nixlore.dev>
In-Reply-To: <331059@nixpkgs.nixlore.dev>
References: <331059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331059/commits/7237f14f6cd2ef389d3c0d9f570c66201f94af33
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyclonedx-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
index b3439723aaff..102151e2d70f 100644
--- a/pkgs/tools/misc/cyclonedx-python/default.nix
+++ b/pkgs/tools/misc/cyclonedx-python/default.nix
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/CycloneDX/cyclonedx-python";
     changelog = "https://github.com/CycloneDX/cyclonedx-python/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ xanderio ];
+    maintainers = lib.teams.cyberus.members;
     mainProgram = "cyclonedx-py";
   };
 }
