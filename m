From: "Nghia Tran Trong" <80335335+emladevops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to yabai v7.0.2
Date: Sat, 16 Mar 2024 05:12:45 +0000
Message-ID: <296344.patch.ba3841f89d16@nixpkgs.nixlore.dev>
In-Reply-To: <296344@nixpkgs.nixlore.dev>
References: <296344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296344/commits/ba3841f89d161f748d848d6ea4b17004e10ec9e8
X-GitHub-Login: beobuild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the scripting addition doesn't work in macOS Sonoma (14.3), the v7.0.2 fixes that.
---
 pkgs/os-specific/darwin/yabai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index cdae949ba982..4b9d5e1aa3d0 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "yabai";
-  version = "6.0.15";
+  version = "7.0.2";
 
   test-version = testers.testVersion {
     package = yabai;
