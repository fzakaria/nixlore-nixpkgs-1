From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tuifimanager: add sigmanificient as a maintainer
Date: Thu, 04 Apr 2024 03:46:26 +0000
Message-ID: <301430.patch.1cc84c9efca8@nixpkgs.nixlore.dev>
In-Reply-To: <301430@nixpkgs.nixlore.dev>
References: <301430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301430/commits/1cc84c9efca8a67ff5461ecd477a4466af62bd0a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/tuifimanager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
index 75c65aaa1313..a3c521344dfd 100644
--- a/pkgs/applications/file-managers/tuifimanager/default.nix
+++ b/pkgs/applications/file-managers/tuifimanager/default.nix
@@ -41,7 +41,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/GiorgosXou/TUIFIManager";
     changelog = "https://github.com/GiorgosXou/TUIFIManager/blob/${src.rev}/CHANGELOG.md";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ michaelBelsanti ];
+    maintainers = with maintainers; [ michaelBelsanti sigmanificient ];
     mainProgram = "tuifi";
   };
 }
