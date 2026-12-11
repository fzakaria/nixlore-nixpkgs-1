From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-terminal: 0.17.7 -> 0.19.1
Date: Fri, 11 Dec 2026 22:37:34 +0000
Message-ID: <601063.patch.9581e4054d9b@nixpkgs.nixlore.dev>
In-Reply-To: <601063@nixpkgs.nixlore.dev>
References: <601063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601063/commits/9581e4054d9b03536a68734e73d2782030cb35fd
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix
index d108f27d9910..0424dff9474f 100644
--- a/pkgs/by-name/op/open-terminal/package.nix
+++ b/pkgs/by-name/op/open-terminal/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "open-terminal";
-  version = "0.17.7";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-terminal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qi0Gme+8267nHRfXvvwQIDmtX8vIBXfN2vivud/PngU=";
+    hash = "sha256-QL9dK6ArTfYBVbS66FfrHtyCeaNqFQoHw23fbG4RA/g=";
   };
 
   build-system = with python3Packages; [ hatchling ];
