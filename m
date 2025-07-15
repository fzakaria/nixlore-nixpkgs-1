From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] xfox: remove unused rec
Date: Tue, 15 Jul 2025 18:28:15 +0000
Message-ID: <425528.patch.8c9c30bac7c6@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/8c9c30bac7c6518f644198b6b35978f172e28340
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>
---
 pkgs/by-name/xf/xfox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index 45da1bc025a4..9698c503cf2f 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -7,7 +7,7 @@ python3Packages.buildPythonApplication rec {
   pname = "xfox";
   version = "1.0.0";
   pyproject = true;
-  src = fetchFromGitHub rec {
+  src = fetchFromGitHub {
     owner = "pxlman";
     repo = "xfox";
     tag = "v${version}";
