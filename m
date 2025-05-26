From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] labelImg: update repository URL
Date: Mon, 26 May 2025 14:28:17 +0000
Message-ID: <411128.patch.9d4bcc0e9c4e@nixpkgs.nixlore.dev>
In-Reply-To: <411128@nixpkgs.nixlore.dev>
References: <411128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411128/commits/9d4bcc0e9c4ea51b9a670631d3f5ce0eb91991b7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labelImg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labelImg/package.nix b/pkgs/by-name/la/labelImg/package.nix
index 739ee325fd95..ab931c835c15 100644
--- a/pkgs/by-name/la/labelImg/package.nix
+++ b/pkgs/by-name/la/labelImg/package.nix
@@ -9,7 +9,7 @@ python3Packages.buildPythonApplication rec {
   pname = "labelImg";
   version = "1.8.6";
   src = fetchFromGitHub {
-    owner = "tzutalin";
+    owner = "HumanSignal";
     repo = "labelImg";
     rev = "v${version}";
     hash = "sha256-RJxCtiDOePajlrjy9cpKETSKsWlH/Dlu1iFMj2aO4XU=";
@@ -44,9 +44,9 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Graphical image annotation tool and label object bounding boxes in images";
     mainProgram = "labelImg";
-    homepage = "https://github.com/tzutalin/labelImg";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = [ maintainers.cmcdragonkai ];
+    homepage = "https://github.com/HumanSignal/labelImg";
   };
 }
