From: "Felix Leitz" <github@lzszt.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Git commit tag as version.
Date: Fri, 22 Mar 2024 22:15:39 +0000
Message-ID: <298188.patch.3452b204837f@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/3452b204837f0ca5165d289e7914c69e0a9ab9f3
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/by-name/de/deej/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
index 020fe56b088b..4d474bee414d 100644
--- a/pkgs/by-name/de/deej/package.nix
+++ b/pkgs/by-name/de/deej/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "omriharel";
     repo = "deej";
-    rev = rev;
+    rev = "v${version}";
     hash = "sha256-T6S3FQ9vxl4R3D+uiJ83z1ueK+3pfASEjpRI+HjIV0M=";
   };
 
