From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annextimelog: unbreak by relaxing rich
Date: Sat, 26 Apr 2025 19:58:15 +0000
Message-ID: <402114.patch.199035900599@nixpkgs.nixlore.dev>
In-Reply-To: <402114@nixpkgs.nixlore.dev>
References: <402114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402114/commits/1990359005998c4023a76f5b81be6d207f4b2448
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annextimelog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/annextimelog/package.nix b/pkgs/by-name/an/annextimelog/package.nix
index da260dbce7ba..e791ce9f7d8b 100644
--- a/pkgs/by-name/an/annextimelog/package.nix
+++ b/pkgs/by-name/an/annextimelog/package.nix
@@ -28,6 +28,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-+3PkG33qKckagSVvVdqkypulO7uu5AMOv8fQiP8IUbs=";
   };
 
+  pythonRelaxDeps = [ "rich" ];
+
   nativeBuildInputs =
     with python3.pkgs;
     [
