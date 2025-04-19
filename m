From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pavolctld: 1.0.1 -> 1.0.2
Date: Sat, 19 Apr 2025 18:48:31 +0000
Message-ID: <400147.patch.14d4068c1c6e@nixpkgs.nixlore.dev>
In-Reply-To: <400147@nixpkgs.nixlore.dev>
References: <400147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400147/commits/14d4068c1c6edfa904d7f89ebd1929a830c6bbdd
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pavolctld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pavolctld/package.nix b/pkgs/by-name/pa/pavolctld/package.nix
index f024e71aabd9..471bd1704141 100644
--- a/pkgs/by-name/pa/pavolctld/package.nix
+++ b/pkgs/by-name/pa/pavolctld/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pavolctld";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchgit {
     url = "https://git.tjkeller.xyz/pavolctld";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
+    hash = "sha256-gNEXED+9BkCCLi8oW2GZi9Azd/zOWUvu/bY0a1WbE/A=";
   };
 
   buildInputs = [ libpulseaudio ];
