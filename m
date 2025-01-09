From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanovna-qt: 20200403 -> 20200507
Date: Thu, 09 Jan 2025 22:58:57 +0000
Message-ID: <372502.patch.066d47b2179e@nixpkgs.nixlore.dev>
In-Reply-To: <372502@nixpkgs.nixlore.dev>
References: <372502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372502/commits/066d47b2179e883e5bb15ff34102ca4683e6b656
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
