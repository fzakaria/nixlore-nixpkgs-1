From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] labelImg: use `src.tag`
Date: Mon, 26 May 2025 14:28:18 +0000
Message-ID: <411128.patch.acdc56953883@nixpkgs.nixlore.dev>
In-Reply-To: <411128@nixpkgs.nixlore.dev>
References: <411128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411128/commits/acdc56953883a3e806e5f6c45b8b1c968a0eb5e9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labelImg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labelImg/package.nix b/pkgs/by-name/la/labelImg/package.nix
index ab931c835c15..280bb02d1b75 100644
--- a/pkgs/by-name/la/labelImg/package.nix
+++ b/pkgs/by-name/la/labelImg/package.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "HumanSignal";
     repo = "labelImg";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-RJxCtiDOePajlrjy9cpKETSKsWlH/Dlu1iFMj2aO4XU=";
   };
   nativeBuildInputs = with python3Packages; [
