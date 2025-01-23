From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanovna-qt: 20200403 -> 20200507
Date: Thu, 23 Jan 2025 16:26:14 +0000
Message-ID: <376171.patch.83ed6d477de8@nixpkgs.nixlore.dev>
In-Reply-To: <376171@nixpkgs.nixlore.dev>
References: <376171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376171/commits/83ed6d477de8eb7c0dab05b4f3179b0c12aec2ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanovna-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanovna-qt/package.nix b/pkgs/by-name/na/nanovna-qt/package.nix
index a507cab49a20..664575494f35 100644
--- a/pkgs/by-name/na/nanovna-qt/package.nix
+++ b/pkgs/by-name/na/nanovna-qt/package.nix
@@ -12,13 +12,13 @@
 stdenv.mkDerivation rec {
   pname = "nanovna-qt";
   # 20200507 dropped support for NanoVNA V2.2
-  version = "20200403";
+  version = "20200507";
 
   src = fetchFromGitHub {
     owner = "nanovna-v2";
     repo = "NanoVNA-QT";
     rev = version;
-    hash = "sha256-0nRpjLglCog9e4bSkaNSwjrwmLwut3Ykr3AaYZCaMEs=";
+    hash = "sha256-yaintP56yn1FdAoXAkgi+tV/jLzKKEyDdqnGDe+bBKc=";
   };
 
   patches = [ ./fix-build.patch ];
