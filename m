From: "Raphael Das Gupta" <raphael.dasgupta@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrefine: set meta.mainProgram
Date: Tue, 06 Feb 2024 13:02:49 +0000
Message-ID: <286741.patch.13f691577549@nixpkgs.nixlore.dev>
In-Reply-To: <286741@nixpkgs.nixlore.dev>
References: <286741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286741/commits/13f691577549b15da69e6c0c631546f4e0531a79
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/openrefine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
index fafdcb03ec03..8e3ea473d113 100644
--- a/pkgs/applications/science/misc/openrefine/default.nix
+++ b/pkgs/applications/science/misc/openrefine/default.nix
@@ -132,5 +132,6 @@ in maven'.buildMavenPackage {
       binaryBytecode  # maven dependencies
     ];
     broken = stdenv.isDarwin;  # builds, doesn't run
+    mainProgram = "refine";
   };
 }
