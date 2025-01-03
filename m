From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcft: 3.1.9 -> 3.1.10
Date: Fri, 03 Jan 2025 01:38:43 +0000
Message-ID: <370442.patch.75e8096a5edb@nixpkgs.nixlore.dev>
In-Reply-To: <370442@nixpkgs.nixlore.dev>
References: <370442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370442/commits/75e8096a5edb0f355c3665c6e2a308d702c3c7f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcft/package.nix b/pkgs/by-name/fc/fcft/package.nix
index 5809b417aa22..e67572e056d0 100644
--- a/pkgs/by-name/fc/fcft/package.nix
+++ b/pkgs/by-name/fc/fcft/package.nix
@@ -34,14 +34,14 @@ in
 
 stdenv.mkDerivation rec {
   pname = "fcft";
-  version = "3.1.9";
+  version = "3.1.10";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "dnkl";
     repo = "fcft";
     rev = version;
-    hash = "sha256-D4W62IHuM7ofEeU/3sp038tv2a1+xQd0mdSKXaY7Ikg=";
+    hash = "sha256-SRNsxXCpJig+uLcyiJKmc+7fRrVz+7IPpkiwMPiFzUM=";
   };
 
   depsBuildBuild = [ pkg-config ];
