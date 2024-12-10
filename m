From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline-turbo: 1.1.1 -> 1.2.0
Date: Tue, 10 Dec 2024 13:51:52 +0000
Message-ID: <363927.patch.ed151d25a029@nixpkgs.nixlore.dev>
In-Reply-To: <363927@nixpkgs.nixlore.dev>
References: <363927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363927/commits/ed151d25a0292535cacc5fceec78f6a1bad33bdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline-turbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
index c5f2bbde63f5..8b8831dddb83 100644
--- a/pkgs/by-name/pa/par2cmdline-turbo/package.nix
+++ b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "par2cmdline-turbo";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "animetosho";
     repo = "par2cmdline-turbo";
     rev = "v${version}";
-    hash = "sha256-EJ6gBja5tPrfsfbqYs8pZDEPmJ6mCPfkUYOTTMFaKG8=";
+    hash = "sha256-GFMFqHiKoQByD8ZYgGm36ehfMP4CvC2F+u2Va20RSNI=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
