From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpgtk: add `meta.mainProgram = wpg`
Date: Sat, 03 Feb 2024 18:33:00 +0000
Message-ID: <286121.patch.fd8fea2bf56e@nixpkgs.nixlore.dev>
In-Reply-To: <286121@nixpkgs.nixlore.dev>
References: <286121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286121/commits/fd8fea2bf56edde8ee411b5cdd7b253075c2de87
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/tools/X11/wpgtk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
index f5489aa8b82f..ae7a106a7899 100644
--- a/pkgs/tools/X11/wpgtk/default.nix
+++ b/pkgs/tools/X11/wpgtk/default.nix
@@ -50,5 +50,6 @@ python3Packages.buildPythonApplication rec {
     license = licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = [ maintainers.melkor333 maintainers.cafkafk ];
+    mainProgram = "wpg";
   };
 }
