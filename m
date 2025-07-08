From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] calibre-web: fix build
Date: Tue, 08 Jul 2025 10:18:11 +0000
Message-ID: <423448.patch.395e2b5f8c42@nixpkgs.nixlore.dev>
In-Reply-To: <423448@nixpkgs.nixlore.dev>
References: <423448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423448/commits/395e2b5f8c42106b620ab6be5e136e9451afc369
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b79c68f48b62a61f815a6b7ac7c6af6892055e2b)
---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 6e7fe46c42fa..c89c1a3307d3 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -133,6 +133,7 @@ python3Packages.buildPythonApplication rec {
     "lxml"
     "pypdf"
     "regex"
+    "tornado"
   ];
 
   nativeCheckInputs = lib.flatten (lib.attrValues optional-dependencies);
