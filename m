From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turtle: 0.10 -> 0.11
Date: Sun, 24 Nov 2024 12:30:12 +0000
Message-ID: <358703.patch.93d07eff43a0@nixpkgs.nixlore.dev>
In-Reply-To: <358703@nixpkgs.nixlore.dev>
References: <358703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358703/commits/93d07eff43a065aea51cc2c2c67e578196b029f8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/philippun1/turtle/-/compare/0.10...0.11
(cherry picked from commit 76c9e6b5a1955258f5ce3316b29174221e7b7163)
---
 pkgs/by-name/tu/turtle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
index 2bf54ee525fd..77a4e279558e 100644
--- a/pkgs/by-name/tu/turtle/package.nix
+++ b/pkgs/by-name/tu/turtle/package.nix
@@ -9,15 +9,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "turtle";
-  version = "0.10";
+  version = "0.11";
   pyproject = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "philippun1";
     repo = "turtle";
-    rev = version;
-    hash = "sha256-hWjxNAf0qy/aJ4Y7nLA5m69k3mEn3/1XaJ58aHQrWug=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-st6Y2hIaMiApoAG7IFoyQC9hKXdvothkv+5toXsUdVA=";
   };
 
   postPatch = ''
