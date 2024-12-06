From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutagen-compose: 0.18.0 -> 0.18.0-1
Date: Fri, 06 Dec 2024 15:56:06 +0000
Message-ID: <362470.patch.ca9a6381a7c0@nixpkgs.nixlore.dev>
In-Reply-To: <362470@nixpkgs.nixlore.dev>
References: <362470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362470/commits/ca9a6381a7c038c75d84952c2764d98d92f8838b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutagen-compose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutagen-compose/package.nix b/pkgs/by-name/mu/mutagen-compose/package.nix
index ad6e236f04e1..db81ca96d5e2 100644
--- a/pkgs/by-name/mu/mutagen-compose/package.nix
+++ b/pkgs/by-name/mu/mutagen-compose/package.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "mutagen-compose";
-  version = "0.18.0";
+  version = "0.18.0-1";
 
   src = fetchFromGitHub {
     owner = "mutagen-io";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Y81m3kUu8R1uFLA+IRXP0llB6iC0uHeSW0SjTBGLmUc=";
+    hash = "sha256-awnRQVoqIISB3ksDlr3ZtzUCuAMAtEts5JX29oM45wI=";
   };
 
   vendorHash = "sha256-2+1PTUvhAS28lMXMLockLvX6aJyZsjuXZq8kIx4un8E=";
