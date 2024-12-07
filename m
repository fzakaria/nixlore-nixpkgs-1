From: "Aly Raffauf" <aly@raffauflabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sat, 07 Dec 2024 22:02:59 +0000
Message-ID: <362949.patch.c58237f1c452@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949/commits/c58237f1c452f37789aadf470623c075848db6e2
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index e39f26d4a84e..6dd2009c8389 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 
 , chromaprint
+, libsForQt5
 , gettext
 , qt5
 
@@ -54,6 +55,7 @@ pythonPackages.buildPythonApplication rec {
     chromaprint
     discid
     fasteners
+    libsForQt5.kio
     markdown
     mutagen
     pyjwt
