From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/in/interactive-html-bom/package.nix
Date: Thu, 06 Mar 2025 15:53:25 +0000
Message-ID: <387628.patch.8bf6e7903def@nixpkgs.nixlore.dev>
In-Reply-To: <387628@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628/commits/8bf6e7903deff8edf22542df0900c83052fb8215
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 74c1cc85fb70..233888ec0883 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -6,7 +6,7 @@
 }:
 
 python3Packages.buildPythonApplication rec {
-  pname = "interactiveHtmlBom";
+  pname = "interactive-html-bom";
   version = "2.9.0";
   pyproject = true;
 
