From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlogo: 1.0.6 -> 1.0.7
Date: Mon, 02 Dec 2024 14:18:28 +0000
Message-ID: <361104.patch.a145c8690642@nixpkgs.nixlore.dev>
In-Reply-To: <361104@nixpkgs.nixlore.dev>
References: <361104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361104/commits/a145c869064277943e601e5ecfca592877850843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlogo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlogo/package.nix b/pkgs/by-name/xl/xlogo/package.nix
index 7b8e9bf52212..8ca1bbb30d8b 100644
--- a/pkgs/by-name/xl/xlogo/package.nix
+++ b/pkgs/by-name/xl/xlogo/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "xlogo";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "app";
     repo = "xlogo";
     rev = "refs/tags/xlogo-${version}";
-    hash = "sha256-S7Z2nGQt07YBHlbA1u/+rvDwtzT381e90jieoiun+E8=";
+    hash = "sha256-KjJhuiFVn34vEZbC7ds4MrcXCHq9PcIpAuaCGBX/EXc=";
   };
 
   nativeBuildInputs = [ xorg-autoconf autoreconfHook pkg-config ];
