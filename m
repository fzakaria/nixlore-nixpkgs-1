From: "Kamil Chmielewski" <kamil.chmielewski@hopin.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile: remove kamilchm from maintainers
Date: Fri, 12 Apr 2024 09:26:08 +0000
Message-ID: <303567.patch.f3d714082edf@nixpkgs.nixlore.dev>
In-Reply-To: <303567@nixpkgs.nixlore.dev>
References: <303567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303567/commits/f3d714082edf4874d63530a46013ced97c3808bf
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 09a0c21a1f88..9a3ecbafc049 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -97,6 +97,6 @@ buildPythonPackage rec {
     description = "A small, flexible, scriptable tiling window manager written in Python";
     mainProgram = "qtile";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ kamilchm arjan-s ];
+    maintainers = with maintainers; [ arjan-s ];
   };
 }
