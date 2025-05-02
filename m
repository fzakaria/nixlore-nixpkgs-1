From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steamback: unbreak by relaxing psutil
Date: Fri, 02 May 2025 17:12:57 +0000
Message-ID: <403683.patch.e1ccec0dea04@nixpkgs.nixlore.dev>
In-Reply-To: <403683@nixpkgs.nixlore.dev>
References: <403683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403683/commits/e1ccec0dea049bfa119f0052d429e910e94921f4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steamback/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
index 662b6a06c6d8..6369d03760cc 100644
--- a/pkgs/tools/games/steamback/default.nix
+++ b/pkgs/tools/games/steamback/default.nix
@@ -45,6 +45,7 @@ buildPythonApplication rec {
     "async-tkinter-loop"
     "platformdirs"
     "Pillow"
+    "psutil"
   ];
 
   checkPhase = ''
