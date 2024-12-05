From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mmseqs2: 15-6f452 -> 16-747c6
Date: Thu, 05 Dec 2024 10:50:22 +0000
Message-ID: <362040.patch.c316132f2510@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/c316132f2510574608e87aaa0e62330d9c44024c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soedinglab/mmseqs2/compare/15-6f452...16-747c6
---
 pkgs/applications/science/biology/mmseqs2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 18acee7a5f14..0dbdf30ce3ab 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mmseqs2";
-  version = "15-6f452";
+  version = "16-747c6";
 
   src = fetchFromGitHub {
     owner = "soedinglab";
     repo = pname;
     rev = version;
-    sha256 = "sha256-L+zOWrGkCLz/wqpBuji8H4/93sDFpcfnDOE8FHq1j84=";
+    sha256 = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
   };
 
   nativeBuildInputs = [ cmake xxd perl installShellFiles ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "Ultra fast and sensitive sequence search and clustering suite";
     mainProgram = "mmseqs";
     homepage = "https://mmseqs.com/";
-    license = licenses.gpl3;
+    license = licenses.mit;
     maintainers = with maintainers; [ natsukium ];
     platforms = platforms.unix;
   };
