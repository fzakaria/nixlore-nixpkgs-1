From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwig-studio: 5.0.11 -> 5.1.2
Date: Sun, 17 Dec 2023 16:09:50 +0000
Message-ID: <275012.patch.eb1e3630bd95@nixpkgs.nixlore.dev>
In-Reply-To: <275012@nixpkgs.nixlore.dev>
References: <275012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275012/commits/eb1e3630bd9571abea22697a714229aae85960a9
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 922e3b866dac..f0c245f049fb 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio";
-  version = "5.1";
+  version = "5.1.2";
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-YRt99LlbiGbRSryMEl9e7U9ugb6++pfuazcpFkFb/mk=";
+    sha256 = "sha256-ZyZSsWaD7iHR9HzZHA0HEkSR2cUuqq7hAxV/ShIt36w=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
