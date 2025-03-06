From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/in/interactive-html-bom/package.nix
Date: Thu, 06 Mar 2025 15:53:24 +0000
Message-ID: <387628.patch.7d6f335d3eb6@nixpkgs.nixlore.dev>
In-Reply-To: <387628@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628/commits/7d6f335d3eb65b3483d65f3c56acb68dbe86d538
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 15bd0b246ad7..74c1cc85fb70 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication rec {
     kicad-small
   ];
 
+  # has no tests
   doCheck = false;
 
   meta = {
