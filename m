From: "Nikhil Singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] choose-gui: 1.3.1 -> 1.5.0
Date: Wed, 09 Jul 2025 04:57:22 +0000
Message-ID: <423701.patch.49efc394218f@nixpkgs.nixlore.dev>
In-Reply-To: <423701@nixpkgs.nixlore.dev>
References: <423701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423701/commits/49efc394218f3ac456ae0275cefcfad088dbf613
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choose-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
index 810d7fefadef..04a74c40d901 100644
--- a/pkgs/by-name/ch/choose-gui/package.nix
+++ b/pkgs/by-name/ch/choose-gui/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "choose-gui";
-  version = "1.3.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "chipsenkbeil";
     repo = "choose";
     rev = version;
-    hash = "sha256-oR0GgMinKcBHaZWdE7O+mdbiLKKjkweECKbi80bjW+c=";
+    hash = "sha256-ewXZpP3XmOuV/MA3fK4BwZnNb2jkE727Sse6oAd4HJk=";
   };
 
   nativeBuildInputs = [ xcbuild ];
