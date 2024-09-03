From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjfx22: 22.0.1-ga -> 22.0.2-ga
Date: Tue, 03 Sep 2024 22:03:13 +0000
Message-ID: <339357.patch.ca7cb5d6ea1d@nixpkgs.nixlore.dev>
In-Reply-To: <339357@nixpkgs.nixlore.dev>
References: <339357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339357/commits/ca7cb5d6ea1dde0f3fb050cb4e086cbfb136d7a4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjfx/22/default.nix | 4 ++--
 pkgs/development/compilers/openjdk/openjfx/22/deps.json   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/22/default.nix b/pkgs/development/compilers/openjdk/openjfx/22/default.nix
index 4359a880ec04..28c8b14c7844 100644
--- a/pkgs/development/compilers/openjdk/openjfx/22/default.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/22/default.nix
@@ -25,7 +25,7 @@
 let
   pname = "openjfx-modular-sdk";
   major = "22";
-  update = ".0.1";
+  update = ".0.2";
   build = "-ga";
   repover = "${major}${update}${build}";
   jdk = openjdk21_headless;
@@ -38,7 +38,7 @@ in stdenv.mkDerivation {
     owner = "openjdk";
     repo = "jfx22u";
     rev = repover;
-    hash = "sha256-VoEufSO+LciUCvoAM86MG1iMjCA3FSb60Ik4OP2Rk/Q=";
+    hash = "sha256-7Q9nZ2p3KfQPt1A2ULwk64OU/5/ghEkcsf9ECD6Ln2g=";
   };
 
   buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg_6 ];
diff --git a/pkgs/development/compilers/openjdk/openjfx/22/deps.json b/pkgs/development/compilers/openjdk/openjfx/22/deps.json
index 9ce577967ae2..a5b5a76852bf 100644
--- a/pkgs/development/compilers/openjdk/openjfx/22/deps.json
+++ b/pkgs/development/compilers/openjdk/openjfx/22/deps.json
@@ -7,8 +7,8 @@
   }
  },
  "https://github.com": {
-  "unicode-org/icu/releases/download/release-73-1/icu4c-73_1-data-bin-l": {
-   "zip": "sha256-QDgpjuAqDDiRcYXvj/Tr3pyLVSx3f9A+TfbGtLGCXiA="
+  "unicode-org/icu/releases/download/release-74-2/icu4c-74_2-data-bin-l": {
+   "zip": "sha256-Ks2xuYIigECWPRg7LdnTISUsYT4PTbIT1LvBBBfN5Wk="
   }
  },
  "https://repo.maven.apache.org/maven2": {
