From: "Helge Gehring" <helgegehring@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klayout: 0.29.5 -> 0.29.6
Date: Wed, 07 Aug 2024 00:58:49 +0000
Message-ID: <332860.patch.3771c772f493@nixpkgs.nixlore.dev>
In-Reply-To: <332860@nixpkgs.nixlore.dev>
References: <332860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332860/commits/3771c772f493dc10f297c4bf8129577e967c63ad
X-GitHub-Login: HelgeGehring
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/klayout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
index c31d4354911a..afff0cd68368 100644
--- a/pkgs/applications/misc/klayout/default.nix
+++ b/pkgs/applications/misc/klayout/default.nix
@@ -5,13 +5,13 @@
 
 mkDerivation rec {
   pname = "klayout";
-  version = "0.29.5";
+  version = "0.29.6";
 
   src = fetchFromGitHub {
     owner = "KLayout";
     repo = "klayout";
     rev = "v${version}";
-    hash = "sha256-V6LrVZJdARUZ+aYGe1fWulbOpr2Qs5oqnclFvmc1vhw=";
+    hash = "sha256-gbbes8CPh+Z9wCeQaAaObZjQvBTMe06z8oR12i6e12M=";
   };
 
   postPatch = ''
