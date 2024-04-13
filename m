From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] handheld-daemon: update license
Date: Sat, 13 Apr 2024 14:17:24 +0000
Message-ID: <303846.patch.2a8d54c511bd@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/2a8d54c511bda43bea18d35d2c08f224f3352a18
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index b5f25f339ffb..f0ce6e9648e3 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/hhd-dev/hhd/";
     description = "Linux support for handheld gaming devices like the Legion Go, ROG Ally, and GPD Win";
     platforms = platforms.linux;
-    license = licenses.mit;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ appsforartists ];
     mainProgram = "hhd";
   };
