From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/79] update docs
Date: Thu, 09 May 2024 22:31:24 +0000
Message-ID: <310445.patch.917c4f00f3a6@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/917c4f00f3a68591dfbed58a830fa2a88fa2901b
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 build_docs/404.html                           |   2 +-
 build_docs/build-helpers.html                 |   2 +-
 .../build-helpers/fetchers.chapter.html       |   2 +-
 build_docs/build-helpers/images.html          |   2 +-
 .../images/appimagetools.section.html         |   2 +-
 .../images/binarycache.section.html           |   2 +-
 .../images/dockertools.section.html           |   2 +-
 .../images/makediskimage.section.html         |   2 +-
 .../images/ocitools.section.html              |   2 +-
 .../images/portableservice.section.html       |   2 +-
 .../images/snaptools.section.html             |   2 +-
 build_docs/build-helpers/special.html         |   2 +-
 .../special/checkpoint-build.section.html     |   2 +-
 .../special/fakenss.section.html              |   2 +-
 .../special/fhs-environments.section.html     |   2 +-
 .../special/makesetuphook.section.html        |   2 +-
 .../special/mkshell.section.html              |   2 +-
 .../special/vm-tools.section.html             |   2 +-
 build_docs/build-helpers/testers.chapter.html |   2 +-
 .../trivial-build-helpers.chapter.html        |   2 +-
 build_docs/contributing.html                  |   2 +-
 .../coding-conventions.chapter.html           |   2 +-
 ...contributing-to-documentation.chapter.html |   2 +-
 .../contributing/quick-start.chapter.html     |   2 +-
 .../reviewing-contributions.chapter.html      |   2 +-
 .../submitting-changes.chapter.html           |   2 +-
 .../vulnerability-roundup.chapter.html        |   2 +-
 build_docs/development.html                   |   2 +-
 .../development/opening-issues.chapter.html   |   2 +-
 build_docs/functions.html                     |   2 +-
 build_docs/functions/debug.section.html       |   2 +-
 build_docs/functions/generators.section.html  |   2 +-
 .../functions/nix-gitignore.section.html      |   2 +-
 .../prefer-remote-fetch.section.html          |   2 +-
 build_docs/hooks/autoconf.section.html        |   2 +-
 build_docs/hooks/automake.section.html        |   2 +-
 build_docs/hooks/autopatchelf.section.html    |   2 +-
 build_docs/hooks/bmake.section.html           |   2 +-
 build_docs/hooks/breakpoint.section.html      |   2 +-
 build_docs/hooks/cmake.section.html           |   2 +-
 build_docs/hooks/gdk-pixbuf.section.html      |   2 +-
 build_docs/hooks/ghc.section.html             |   2 +-
 build_docs/hooks/gnome.section.html           |   2 +-
 build_docs/hooks/index.html                   |   2 +-
 .../hooks/installShellFiles.section.html      |   2 +-
 build_docs/hooks/libiconv.section.html        |   2 +-
 build_docs/hooks/libxml2.section.html         |   2 +-
 build_docs/hooks/meson.section.html           |   2 +-
 build_docs/hooks/mpi-check-hook.section.html  |   2 +-
 build_docs/hooks/ninja.section.html           |   2 +-
 .../hooks/patch-rc-path-hooks.section.html    |   2 +-
 build_docs/hooks/perl.section.html            |   2 +-
 build_docs/hooks/pkg-config.section.html      |   2 +-
 .../hooks/postgresql-test-hook.section.html   |   2 +-
 build_docs/hooks/python.section.html          |   2 +-
 build_docs/hooks/scons.section.html           |   2 +-
 build_docs/hooks/tetex-tex-live.section.html  |   2 +-
 build_docs/hooks/unzip.section.html           |   2 +-
 .../hooks/validatePkgConfig.section.html      |   2 +-
 build_docs/hooks/waf.section.html             |   2 +-
 build_docs/hooks/xcbuild.section.html         |   2 +-
 build_docs/hooks/zig.section.html             |   2 +-
 build_docs/index.html                         |   2 +-
 .../languages-frameworks/agda.section.html    |   2 +-
 .../languages-frameworks/android.section.html |   2 +-
 .../languages-frameworks/beam.section.html    |   2 +-
 .../languages-frameworks/bower.section.html   |   2 +-
 .../languages-frameworks/chicken.section.html |   2 +-
 .../languages-frameworks/coq.section.html     |   2 +-
 .../languages-frameworks/crystal.section.html |   2 +-
 .../languages-frameworks/cuda.section.html    |   2 +-
 .../languages-frameworks/cuelang.section.html |   2 +-
 .../languages-frameworks/dart.section.html    |   2 +-
 .../languages-frameworks/dhall.section.html   |   2 +-
 .../languages-frameworks/dotnet.section.html  |   2 +-
 .../emscripten.section.html                   |   2 +-
 .../languages-frameworks/gnome.section.html   |   2 +-
 .../languages-frameworks/go.section.html      |   2 +-
 .../languages-frameworks/haskell.section.html |   2 +-
 .../languages-frameworks/hy.section.html      |   2 +-
 .../languages-frameworks/idris.section.html   |   2 +-
 .../languages-frameworks/idris2.section.html  |   2 +-
 build_docs/languages-frameworks/index.html    |   2 +-
 .../languages-frameworks/ios.section.html     |   2 +-
 .../languages-frameworks/java.section.html    |   2 +-
 .../javascript.section.html                   |   2 +-
 .../languages-frameworks/julia.section.html   |   2 +-
 .../languages-frameworks/lisp.section.html    |   2 +-
 .../languages-frameworks/lua.section.html     |   2 +-
 .../languages-frameworks/maven.section.html   |   2 +-
 .../languages-frameworks/nim.section.html     |   2 +-
 .../languages-frameworks/ocaml.section.html   |   2 +-
 .../languages-frameworks/octave.section.html  |   2 +-
 .../languages-frameworks/perl.section.html    |   2 +-
 .../languages-frameworks/php.section.html     |   2 +-
 .../pkg-config.section.html                   |   2 +-
 .../languages-frameworks/python.section.html  |   2 +-
 .../languages-frameworks/qt.section.html      |   2 +-
 .../languages-frameworks/r.section.html       |   2 +-
 .../languages-frameworks/ruby.section.html    |   2 +-
 .../languages-frameworks/rust.section.html    |   2 +-
 .../languages-frameworks/swift.section.html   |   2 +-
 .../languages-frameworks/texlive.section.html |   2 +-
 .../titanium.section.html                     |   2 +-
 .../languages-frameworks/vim.section.html     |   2 +-
 build_docs/lib.html                           |   2 +-
 .../module-system/module-system.chapter.html  |   2 +-
 .../packages/cataclysm-dda.section.html       |   2 +-
 build_docs/packages/citrix.section.html       |   2 +-
 .../packages/darwin-builder.section.html      |   2 +-
 build_docs/packages/dlib.section.html         |   2 +-
 build_docs/packages/eclipse.section.html      |   2 +-
 build_docs/packages/elm.section.html          |   2 +-
 build_docs/packages/emacs.section.html        |   2 +-
 build_docs/packages/etc-files.section.html    |   2 +-
 build_docs/packages/firefox.section.html      |   2 +-
 build_docs/packages/fish.section.html         |   2 +-
 build_docs/packages/fuse.section.html         |   2 +-
 build_docs/packages/ibus.section.html         |   2 +-
 build_docs/packages/index.html                |   2 +-
 build_docs/packages/kakoune.section.html      |   2 +-
 build_docs/packages/linux.section.html        |   2 +-
 build_docs/packages/locales.section.html      |   2 +-
 build_docs/packages/nginx.section.html        |   2 +-
 build_docs/packages/opengl.section.html       |   2 +-
 .../packages/shell-helpers.section.html       |   2 +-
 build_docs/packages/steam.section.html        |   2 +-
 build_docs/packages/urxvt.section.html        |   2 +-
 build_docs/packages/weechat.section.html      |   2 +-
 build_docs/packages/xorg.section.html         |   2 +-
 build_docs/preface.chapter.html               |   2 +-
 build_docs/sitemap.xml.gz                     | Bin 1271 -> 1271 bytes
 build_docs/stdenv.html                        |   2 +-
 .../stdenv/cross-compilation.chapter.html     |   2 +-
 build_docs/stdenv/meta.chapter.html           |   2 +-
 .../stdenv/multiple-output.chapter.html       |   2 +-
 build_docs/stdenv/platform-notes.chapter.html |   2 +-
 build_docs/stdenv/stdenv.chapter.html         |   2 +-
 build_docs/using-nixpkgs.html                 |   2 +-
 build_docs/using/configuration.chapter.html   |   2 +-
 build_docs/using/overlays.chapter.html        |   2 +-
 build_docs/using/overrides.chapter.html       |   2 +-
 .../using/platform-support.chapter.html       |   2 +-
 143 files changed, 142 insertions(+), 142 deletions(-)

diff --git a/build_docs/404.html b/build_docs/404.html
index 4fc16960bc90..630af5e857e7 100644
--- a/build_docs/404.html
+++ b/build_docs/404.html
@@ -13,7 +13,7 @@
       
       
       
-      <link rel="icon" href="/nervosys/Botnix/images/rune.svg">
+      <link rel="icon" href="/nervosys/Botnix/media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers.html b/build_docs/build-helpers.html
index 81edd3277928..573055ab4314 100644
--- a/build_docs/build-helpers.html
+++ b/build_docs/build-helpers.html
@@ -19,7 +19,7 @@
         <link rel="next" href="contributing.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/fetchers.chapter.html b/build_docs/build-helpers/fetchers.chapter.html
index 486a7095ec16..830636d30584 100644
--- a/build_docs/build-helpers/fetchers.chapter.html
+++ b/build_docs/build-helpers/fetchers.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="images.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images.html b/build_docs/build-helpers/images.html
index bf3dffc981c5..bbc3690fcccb 100644
--- a/build_docs/build-helpers/images.html
+++ b/build_docs/build-helpers/images.html
@@ -19,7 +19,7 @@
         <link rel="next" href="special.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/appimagetools.section.html b/build_docs/build-helpers/images/appimagetools.section.html
index 3f4138921937..76ce521ab8ac 100644
--- a/build_docs/build-helpers/images/appimagetools.section.html
+++ b/build_docs/build-helpers/images/appimagetools.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="binarycache.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/binarycache.section.html b/build_docs/build-helpers/images/binarycache.section.html
index a94599cfdba0..12bb6ea2195b 100644
--- a/build_docs/build-helpers/images/binarycache.section.html
+++ b/build_docs/build-helpers/images/binarycache.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="dockertools.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/dockertools.section.html b/build_docs/build-helpers/images/dockertools.section.html
index 4e6e22713a17..1d39943c9ea7 100644
--- a/build_docs/build-helpers/images/dockertools.section.html
+++ b/build_docs/build-helpers/images/dockertools.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="makediskimage.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/makediskimage.section.html b/build_docs/build-helpers/images/makediskimage.section.html
index 8b17e12641b7..f7c0843a5121 100644
--- a/build_docs/build-helpers/images/makediskimage.section.html
+++ b/build_docs/build-helpers/images/makediskimage.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ocitools.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/ocitools.section.html b/build_docs/build-helpers/images/ocitools.section.html
index d555e6b4f9df..0456096e5e08 100644
--- a/build_docs/build-helpers/images/ocitools.section.html
+++ b/build_docs/build-helpers/images/ocitools.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="portableservice.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/portableservice.section.html b/build_docs/build-helpers/images/portableservice.section.html
index 0896af2b263c..68ccfdc7ece4 100644
--- a/build_docs/build-helpers/images/portableservice.section.html
+++ b/build_docs/build-helpers/images/portableservice.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="snaptools.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/images/snaptools.section.html b/build_docs/build-helpers/images/snaptools.section.html
index b28c3b1efce8..a7b70f59cc48 100644
--- a/build_docs/build-helpers/images/snaptools.section.html
+++ b/build_docs/build-helpers/images/snaptools.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../special/checkpoint-build.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special.html b/build_docs/build-helpers/special.html
index aa7980a42dd2..4b7546636a0c 100644
--- a/build_docs/build-helpers/special.html
+++ b/build_docs/build-helpers/special.html
@@ -19,7 +19,7 @@
         <link rel="next" href="testers.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/checkpoint-build.section.html b/build_docs/build-helpers/special/checkpoint-build.section.html
index 29006d85a811..6a4e9f3f2738 100644
--- a/build_docs/build-helpers/special/checkpoint-build.section.html
+++ b/build_docs/build-helpers/special/checkpoint-build.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="fakenss.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/fakenss.section.html b/build_docs/build-helpers/special/fakenss.section.html
index b0e94ca6b640..10002150b3df 100644
--- a/build_docs/build-helpers/special/fakenss.section.html
+++ b/build_docs/build-helpers/special/fakenss.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="fhs-environments.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/fhs-environments.section.html b/build_docs/build-helpers/special/fhs-environments.section.html
index a6daaa69e22c..3515a115d3b0 100644
--- a/build_docs/build-helpers/special/fhs-environments.section.html
+++ b/build_docs/build-helpers/special/fhs-environments.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="makesetuphook.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/makesetuphook.section.html b/build_docs/build-helpers/special/makesetuphook.section.html
index ee7bf9457461..c109b2c2788b 100644
--- a/build_docs/build-helpers/special/makesetuphook.section.html
+++ b/build_docs/build-helpers/special/makesetuphook.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="mkshell.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/mkshell.section.html b/build_docs/build-helpers/special/mkshell.section.html
index 9be6b7d0b16a..57ed11adcfbc 100644
--- a/build_docs/build-helpers/special/mkshell.section.html
+++ b/build_docs/build-helpers/special/mkshell.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="vm-tools.section.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/special/vm-tools.section.html b/build_docs/build-helpers/special/vm-tools.section.html
index 4aa2e203182c..f9fd354e4a79 100644
--- a/build_docs/build-helpers/special/vm-tools.section.html
+++ b/build_docs/build-helpers/special/vm-tools.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../../contributing/coding-conventions.chapter.html">
       
       
-      <link rel="icon" href="../../images/rune.svg">
+      <link rel="icon" href="../../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/testers.chapter.html b/build_docs/build-helpers/testers.chapter.html
index d73bcdbebdf6..98ccaed1967d 100644
--- a/build_docs/build-helpers/testers.chapter.html
+++ b/build_docs/build-helpers/testers.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="trivial-build-helpers.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/build-helpers/trivial-build-helpers.chapter.html b/build_docs/build-helpers/trivial-build-helpers.chapter.html
index c05839b40718..d0d7ef75346e 100644
--- a/build_docs/build-helpers/trivial-build-helpers.chapter.html
+++ b/build_docs/build-helpers/trivial-build-helpers.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="images/appimagetools.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing.html b/build_docs/contributing.html
index 995d909662d6..3ae60a142b92 100644
--- a/build_docs/contributing.html
+++ b/build_docs/contributing.html
@@ -19,7 +19,7 @@
         <link rel="next" href="development.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/coding-conventions.chapter.html b/build_docs/contributing/coding-conventions.chapter.html
index 29fc9f0936ae..4aa52a4de9ca 100644
--- a/build_docs/contributing/coding-conventions.chapter.html
+++ b/build_docs/contributing/coding-conventions.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="contributing-to-documentation.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/contributing-to-documentation.chapter.html b/build_docs/contributing/contributing-to-documentation.chapter.html
index 019915586653..677ee58cd818 100644
--- a/build_docs/contributing/contributing-to-documentation.chapter.html
+++ b/build_docs/contributing/contributing-to-documentation.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="quick-start.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/quick-start.chapter.html b/build_docs/contributing/quick-start.chapter.html
index 0705a419f464..11c5b7a3ed35 100644
--- a/build_docs/contributing/quick-start.chapter.html
+++ b/build_docs/contributing/quick-start.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="reviewing-contributions.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/reviewing-contributions.chapter.html b/build_docs/contributing/reviewing-contributions.chapter.html
index 1b9f048fc7df..5ca709c2fcd9 100644
--- a/build_docs/contributing/reviewing-contributions.chapter.html
+++ b/build_docs/contributing/reviewing-contributions.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="submitting-changes.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/submitting-changes.chapter.html b/build_docs/contributing/submitting-changes.chapter.html
index 19e0a0e96946..99a1fc09095a 100644
--- a/build_docs/contributing/submitting-changes.chapter.html
+++ b/build_docs/contributing/submitting-changes.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="vulnerability-roundup.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/contributing/vulnerability-roundup.chapter.html b/build_docs/contributing/vulnerability-roundup.chapter.html
index 008887bc5ad0..7883e0e0ce31 100644
--- a/build_docs/contributing/vulnerability-roundup.chapter.html
+++ b/build_docs/contributing/vulnerability-roundup.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../development/opening-issues.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/development.html b/build_docs/development.html
index 42dde9b4a45d..802ce9e4ccd4 100644
--- a/build_docs/development.html
+++ b/build_docs/development.html
@@ -19,7 +19,7 @@
         <link rel="next" href="functions.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/development/opening-issues.chapter.html b/build_docs/development/opening-issues.chapter.html
index bd7ea6d869c7..9227c74671fa 100644
--- a/build_docs/development/opening-issues.chapter.html
+++ b/build_docs/development/opening-issues.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../functions/debug.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/functions.html b/build_docs/functions.html
index 07d083616459..f4b32c6e7a14 100644
--- a/build_docs/functions.html
+++ b/build_docs/functions.html
@@ -19,7 +19,7 @@
         <link rel="next" href="lib.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/functions/debug.section.html b/build_docs/functions/debug.section.html
index c1d519487b08..0936a31de3a8 100644
--- a/build_docs/functions/debug.section.html
+++ b/build_docs/functions/debug.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="generators.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/functions/generators.section.html b/build_docs/functions/generators.section.html
index e666efde22fc..1395ea523156 100644
--- a/build_docs/functions/generators.section.html
+++ b/build_docs/functions/generators.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="nix-gitignore.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/functions/nix-gitignore.section.html b/build_docs/functions/nix-gitignore.section.html
index 3762dd102147..e8037efc99c3 100644
--- a/build_docs/functions/nix-gitignore.section.html
+++ b/build_docs/functions/nix-gitignore.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="prefer-remote-fetch.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/functions/prefer-remote-fetch.section.html b/build_docs/functions/prefer-remote-fetch.section.html
index 37be26b7b087..99aac5a4e923 100644
--- a/build_docs/functions/prefer-remote-fetch.section.html
+++ b/build_docs/functions/prefer-remote-fetch.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../hooks/index.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/autoconf.section.html b/build_docs/hooks/autoconf.section.html
index 1914af74b385..538b4e4e387d 100644
--- a/build_docs/hooks/autoconf.section.html
+++ b/build_docs/hooks/autoconf.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="automake.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/automake.section.html b/build_docs/hooks/automake.section.html
index 571334464b66..3086abf5fe57 100644
--- a/build_docs/hooks/automake.section.html
+++ b/build_docs/hooks/automake.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="autopatchelf.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/autopatchelf.section.html b/build_docs/hooks/autopatchelf.section.html
index 797d77341598..83f7112c4496 100644
--- a/build_docs/hooks/autopatchelf.section.html
+++ b/build_docs/hooks/autopatchelf.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="bmake.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/bmake.section.html b/build_docs/hooks/bmake.section.html
index c6318c96940c..9d1d1e748d80 100644
--- a/build_docs/hooks/bmake.section.html
+++ b/build_docs/hooks/bmake.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="breakpoint.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/breakpoint.section.html b/build_docs/hooks/breakpoint.section.html
index 80bea9013b79..f9c8abf2db90 100644
--- a/build_docs/hooks/breakpoint.section.html
+++ b/build_docs/hooks/breakpoint.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="cmake.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/cmake.section.html b/build_docs/hooks/cmake.section.html
index de47dd2dcf8c..fb0bb87123f2 100644
--- a/build_docs/hooks/cmake.section.html
+++ b/build_docs/hooks/cmake.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="gdk-pixbuf.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/gdk-pixbuf.section.html b/build_docs/hooks/gdk-pixbuf.section.html
index 69d2a10eda40..49fef42d5081 100644
--- a/build_docs/hooks/gdk-pixbuf.section.html
+++ b/build_docs/hooks/gdk-pixbuf.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ghc.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/ghc.section.html b/build_docs/hooks/ghc.section.html
index 938a22fb3b08..8f30f7333261 100644
--- a/build_docs/hooks/ghc.section.html
+++ b/build_docs/hooks/ghc.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="gnome.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/gnome.section.html b/build_docs/hooks/gnome.section.html
index 73c6968d029b..8e6b9717ca21 100644
--- a/build_docs/hooks/gnome.section.html
+++ b/build_docs/hooks/gnome.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="installShellFiles.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/index.html b/build_docs/hooks/index.html
index 74e2075679bc..59ccf309960b 100644
--- a/build_docs/hooks/index.html
+++ b/build_docs/hooks/index.html
@@ -19,7 +19,7 @@
         <link rel="next" href="autoconf.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/installShellFiles.section.html b/build_docs/hooks/installShellFiles.section.html
index cdba5d28ed36..e120dead6e7e 100644
--- a/build_docs/hooks/installShellFiles.section.html
+++ b/build_docs/hooks/installShellFiles.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="libiconv.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/libiconv.section.html b/build_docs/hooks/libiconv.section.html
index 76eafc08b395..fc6d10cecf95 100644
--- a/build_docs/hooks/libiconv.section.html
+++ b/build_docs/hooks/libiconv.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="libxml2.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/libxml2.section.html b/build_docs/hooks/libxml2.section.html
index 5ff4b071bb07..e06ec567a3de 100644
--- a/build_docs/hooks/libxml2.section.html
+++ b/build_docs/hooks/libxml2.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="meson.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/meson.section.html b/build_docs/hooks/meson.section.html
index b92451d188c5..f5c624d772d0 100644
--- a/build_docs/hooks/meson.section.html
+++ b/build_docs/hooks/meson.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="mpi-check-hook.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/mpi-check-hook.section.html b/build_docs/hooks/mpi-check-hook.section.html
index 6c925791206c..1fe65597a499 100644
--- a/build_docs/hooks/mpi-check-hook.section.html
+++ b/build_docs/hooks/mpi-check-hook.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ninja.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/ninja.section.html b/build_docs/hooks/ninja.section.html
index 759929a05ad2..405968524e0e 100644
--- a/build_docs/hooks/ninja.section.html
+++ b/build_docs/hooks/ninja.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="patch-rc-path-hooks.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/patch-rc-path-hooks.section.html b/build_docs/hooks/patch-rc-path-hooks.section.html
index 6374a666f48b..604aa5710d52 100644
--- a/build_docs/hooks/patch-rc-path-hooks.section.html
+++ b/build_docs/hooks/patch-rc-path-hooks.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="perl.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/perl.section.html b/build_docs/hooks/perl.section.html
index e89b66261d0e..f35830824175 100644
--- a/build_docs/hooks/perl.section.html
+++ b/build_docs/hooks/perl.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="pkg-config.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/pkg-config.section.html b/build_docs/hooks/pkg-config.section.html
index 2108bd3730f0..ac2a3d5388c7 100644
--- a/build_docs/hooks/pkg-config.section.html
+++ b/build_docs/hooks/pkg-config.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="postgresql-test-hook.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/postgresql-test-hook.section.html b/build_docs/hooks/postgresql-test-hook.section.html
index f18f5c413fa4..7c74c6ffc026 100644
--- a/build_docs/hooks/postgresql-test-hook.section.html
+++ b/build_docs/hooks/postgresql-test-hook.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="python.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/python.section.html b/build_docs/hooks/python.section.html
index 02cb14be39cf..06a3ff4f5f7e 100644
--- a/build_docs/hooks/python.section.html
+++ b/build_docs/hooks/python.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="scons.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/scons.section.html b/build_docs/hooks/scons.section.html
index b0b830bccd3b..92930de11277 100644
--- a/build_docs/hooks/scons.section.html
+++ b/build_docs/hooks/scons.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="tetex-tex-live.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/tetex-tex-live.section.html b/build_docs/hooks/tetex-tex-live.section.html
index 139e59f5715f..f963a94a85bb 100644
--- a/build_docs/hooks/tetex-tex-live.section.html
+++ b/build_docs/hooks/tetex-tex-live.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="unzip.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/unzip.section.html b/build_docs/hooks/unzip.section.html
index 9084c0e54cf6..8fcfe6ac7d2a 100644
--- a/build_docs/hooks/unzip.section.html
+++ b/build_docs/hooks/unzip.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="validatePkgConfig.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/validatePkgConfig.section.html b/build_docs/hooks/validatePkgConfig.section.html
index 15b6f9d175a5..b63f8c96c96d 100644
--- a/build_docs/hooks/validatePkgConfig.section.html
+++ b/build_docs/hooks/validatePkgConfig.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="waf.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/waf.section.html b/build_docs/hooks/waf.section.html
index da3d4c9b96d6..0925b2002e2e 100644
--- a/build_docs/hooks/waf.section.html
+++ b/build_docs/hooks/waf.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="xcbuild.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/xcbuild.section.html b/build_docs/hooks/xcbuild.section.html
index 34f330b81c2f..9ba165f1a011 100644
--- a/build_docs/hooks/xcbuild.section.html
+++ b/build_docs/hooks/xcbuild.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="zig.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/hooks/zig.section.html b/build_docs/hooks/zig.section.html
index fca605a84d21..5ad8a8159fa1 100644
--- a/build_docs/hooks/zig.section.html
+++ b/build_docs/hooks/zig.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../languages-frameworks/index.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/index.html b/build_docs/index.html
index 10cdb1f8a543..b5066bbe69b4 100644
--- a/build_docs/index.html
+++ b/build_docs/index.html
@@ -17,7 +17,7 @@
         <link rel="next" href="build-helpers.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/agda.section.html b/build_docs/languages-frameworks/agda.section.html
index e6e659b465c4..9afc38c36698 100644
--- a/build_docs/languages-frameworks/agda.section.html
+++ b/build_docs/languages-frameworks/agda.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="android.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/android.section.html b/build_docs/languages-frameworks/android.section.html
index bd646e3a36dc..78500c171cc1 100644
--- a/build_docs/languages-frameworks/android.section.html
+++ b/build_docs/languages-frameworks/android.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="beam.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/beam.section.html b/build_docs/languages-frameworks/beam.section.html
index a2fd7b881f28..6e822ae92673 100644
--- a/build_docs/languages-frameworks/beam.section.html
+++ b/build_docs/languages-frameworks/beam.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="bower.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/bower.section.html b/build_docs/languages-frameworks/bower.section.html
index 5e8f30d45b4e..2e654b206cec 100644
--- a/build_docs/languages-frameworks/bower.section.html
+++ b/build_docs/languages-frameworks/bower.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="chicken.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/chicken.section.html b/build_docs/languages-frameworks/chicken.section.html
index 716457e0e00b..686d08c22454 100644
--- a/build_docs/languages-frameworks/chicken.section.html
+++ b/build_docs/languages-frameworks/chicken.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="coq.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/coq.section.html b/build_docs/languages-frameworks/coq.section.html
index fda11f839894..5b44f357992b 100644
--- a/build_docs/languages-frameworks/coq.section.html
+++ b/build_docs/languages-frameworks/coq.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="crystal.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/crystal.section.html b/build_docs/languages-frameworks/crystal.section.html
index 56f37c64d907..35ae6fc89d6e 100644
--- a/build_docs/languages-frameworks/crystal.section.html
+++ b/build_docs/languages-frameworks/crystal.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="cuda.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/cuda.section.html b/build_docs/languages-frameworks/cuda.section.html
index 9d2613f15692..cbaf831edeff 100644
--- a/build_docs/languages-frameworks/cuda.section.html
+++ b/build_docs/languages-frameworks/cuda.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="cuelang.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/cuelang.section.html b/build_docs/languages-frameworks/cuelang.section.html
index 6378564898b9..148b8a163518 100644
--- a/build_docs/languages-frameworks/cuelang.section.html
+++ b/build_docs/languages-frameworks/cuelang.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="dart.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/dart.section.html b/build_docs/languages-frameworks/dart.section.html
index ec05c632175f..6936c87525b2 100644
--- a/build_docs/languages-frameworks/dart.section.html
+++ b/build_docs/languages-frameworks/dart.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="dhall.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/dhall.section.html b/build_docs/languages-frameworks/dhall.section.html
index 9b71bafa90d8..bb109ab6cb74 100644
--- a/build_docs/languages-frameworks/dhall.section.html
+++ b/build_docs/languages-frameworks/dhall.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="dotnet.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/dotnet.section.html b/build_docs/languages-frameworks/dotnet.section.html
index 71a25f4856b8..f273e7e1b506 100644
--- a/build_docs/languages-frameworks/dotnet.section.html
+++ b/build_docs/languages-frameworks/dotnet.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="emscripten.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/emscripten.section.html b/build_docs/languages-frameworks/emscripten.section.html
index 5337eba9210a..540b3397cc0d 100644
--- a/build_docs/languages-frameworks/emscripten.section.html
+++ b/build_docs/languages-frameworks/emscripten.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="gnome.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/gnome.section.html b/build_docs/languages-frameworks/gnome.section.html
index e131dd8f4ae5..5b0280703056 100644
--- a/build_docs/languages-frameworks/gnome.section.html
+++ b/build_docs/languages-frameworks/gnome.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="go.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/go.section.html b/build_docs/languages-frameworks/go.section.html
index 880edc723e3b..c66de79a33df 100644
--- a/build_docs/languages-frameworks/go.section.html
+++ b/build_docs/languages-frameworks/go.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="haskell.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/haskell.section.html b/build_docs/languages-frameworks/haskell.section.html
index cd90af537443..1f05eba24947 100644
--- a/build_docs/languages-frameworks/haskell.section.html
+++ b/build_docs/languages-frameworks/haskell.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="hy.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/hy.section.html b/build_docs/languages-frameworks/hy.section.html
index e4954778cb30..8545adab1894 100644
--- a/build_docs/languages-frameworks/hy.section.html
+++ b/build_docs/languages-frameworks/hy.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="idris.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/idris.section.html b/build_docs/languages-frameworks/idris.section.html
index eabebfb4a8d2..28dd2dfa97bb 100644
--- a/build_docs/languages-frameworks/idris.section.html
+++ b/build_docs/languages-frameworks/idris.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="idris2.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/idris2.section.html b/build_docs/languages-frameworks/idris2.section.html
index 3e5b066c1d0f..57cc147e73aa 100644
--- a/build_docs/languages-frameworks/idris2.section.html
+++ b/build_docs/languages-frameworks/idris2.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ios.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/index.html b/build_docs/languages-frameworks/index.html
index ed0bd0db0c29..526c8ef08c7d 100644
--- a/build_docs/languages-frameworks/index.html
+++ b/build_docs/languages-frameworks/index.html
@@ -19,7 +19,7 @@
         <link rel="next" href="agda.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/ios.section.html b/build_docs/languages-frameworks/ios.section.html
index 48727653d67b..8fc5dc20eeef 100644
--- a/build_docs/languages-frameworks/ios.section.html
+++ b/build_docs/languages-frameworks/ios.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="java.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/java.section.html b/build_docs/languages-frameworks/java.section.html
index 52a3bdf16678..a1bed91820b9 100644
--- a/build_docs/languages-frameworks/java.section.html
+++ b/build_docs/languages-frameworks/java.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="javascript.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/javascript.section.html b/build_docs/languages-frameworks/javascript.section.html
index e7f43c9dbd3d..a4104d24460c 100644
--- a/build_docs/languages-frameworks/javascript.section.html
+++ b/build_docs/languages-frameworks/javascript.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="julia.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/julia.section.html b/build_docs/languages-frameworks/julia.section.html
index ad9a30b2ede9..d330d63edf47 100644
--- a/build_docs/languages-frameworks/julia.section.html
+++ b/build_docs/languages-frameworks/julia.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="lisp.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/lisp.section.html b/build_docs/languages-frameworks/lisp.section.html
index ff771fa2540c..49935d4a27bb 100644
--- a/build_docs/languages-frameworks/lisp.section.html
+++ b/build_docs/languages-frameworks/lisp.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="lua.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/lua.section.html b/build_docs/languages-frameworks/lua.section.html
index 1d7b6a23aeb4..3486f0b882e9 100644
--- a/build_docs/languages-frameworks/lua.section.html
+++ b/build_docs/languages-frameworks/lua.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="maven.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/maven.section.html b/build_docs/languages-frameworks/maven.section.html
index d7b27e2d2ae3..3d84e931de8c 100644
--- a/build_docs/languages-frameworks/maven.section.html
+++ b/build_docs/languages-frameworks/maven.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="nim.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/nim.section.html b/build_docs/languages-frameworks/nim.section.html
index 0439cb419546..9c6bbf8c25be 100644
--- a/build_docs/languages-frameworks/nim.section.html
+++ b/build_docs/languages-frameworks/nim.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ocaml.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/ocaml.section.html b/build_docs/languages-frameworks/ocaml.section.html
index 6fcd40089f91..d872f06fab05 100644
--- a/build_docs/languages-frameworks/ocaml.section.html
+++ b/build_docs/languages-frameworks/ocaml.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="octave.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/octave.section.html b/build_docs/languages-frameworks/octave.section.html
index 50e064adeb1c..249f1fc9e7fd 100644
--- a/build_docs/languages-frameworks/octave.section.html
+++ b/build_docs/languages-frameworks/octave.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="perl.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/perl.section.html b/build_docs/languages-frameworks/perl.section.html
index c151f5a37b05..84d55568eac5 100644
--- a/build_docs/languages-frameworks/perl.section.html
+++ b/build_docs/languages-frameworks/perl.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="php.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/php.section.html b/build_docs/languages-frameworks/php.section.html
index fd1b35e88557..8f01a89afd59 100644
--- a/build_docs/languages-frameworks/php.section.html
+++ b/build_docs/languages-frameworks/php.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="pkg-config.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/pkg-config.section.html b/build_docs/languages-frameworks/pkg-config.section.html
index 1d532a2f912b..3bba7120fa47 100644
--- a/build_docs/languages-frameworks/pkg-config.section.html
+++ b/build_docs/languages-frameworks/pkg-config.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="python.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/python.section.html b/build_docs/languages-frameworks/python.section.html
index d2f46e64fc2a..a7c3ac9a3368 100644
--- a/build_docs/languages-frameworks/python.section.html
+++ b/build_docs/languages-frameworks/python.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="qt.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/qt.section.html b/build_docs/languages-frameworks/qt.section.html
index 83f9c77336d6..9ad1342af8a3 100644
--- a/build_docs/languages-frameworks/qt.section.html
+++ b/build_docs/languages-frameworks/qt.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="r.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/r.section.html b/build_docs/languages-frameworks/r.section.html
index fc51e41b13be..76e00a9baac9 100644
--- a/build_docs/languages-frameworks/r.section.html
+++ b/build_docs/languages-frameworks/r.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ruby.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/ruby.section.html b/build_docs/languages-frameworks/ruby.section.html
index 2fe3031a2478..d94cc2fc0198 100644
--- a/build_docs/languages-frameworks/ruby.section.html
+++ b/build_docs/languages-frameworks/ruby.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="rust.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/rust.section.html b/build_docs/languages-frameworks/rust.section.html
index bc9946776e23..d76ab6873e21 100644
--- a/build_docs/languages-frameworks/rust.section.html
+++ b/build_docs/languages-frameworks/rust.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="swift.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/swift.section.html b/build_docs/languages-frameworks/swift.section.html
index ce9856137222..2645fbb75d9d 100644
--- a/build_docs/languages-frameworks/swift.section.html
+++ b/build_docs/languages-frameworks/swift.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="texlive.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/texlive.section.html b/build_docs/languages-frameworks/texlive.section.html
index a882f48f5668..9028ba268fc6 100644
--- a/build_docs/languages-frameworks/texlive.section.html
+++ b/build_docs/languages-frameworks/texlive.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="titanium.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/titanium.section.html b/build_docs/languages-frameworks/titanium.section.html
index fe33af02eedc..9d4c52cef450 100644
--- a/build_docs/languages-frameworks/titanium.section.html
+++ b/build_docs/languages-frameworks/titanium.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="vim.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/languages-frameworks/vim.section.html b/build_docs/languages-frameworks/vim.section.html
index f721a2d45e95..906062489206 100644
--- a/build_docs/languages-frameworks/vim.section.html
+++ b/build_docs/languages-frameworks/vim.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../module-system/module-system.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/lib.html b/build_docs/lib.html
index 9f003a0f28bf..fa95effbd863 100644
--- a/build_docs/lib.html
+++ b/build_docs/lib.html
@@ -19,7 +19,7 @@
         <link rel="next" href="preface.chapter.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/module-system/module-system.chapter.html b/build_docs/module-system/module-system.chapter.html
index 6b72dfdbb03b..5a65011d6add 100644
--- a/build_docs/module-system/module-system.chapter.html
+++ b/build_docs/module-system/module-system.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../packages/index.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/cataclysm-dda.section.html b/build_docs/packages/cataclysm-dda.section.html
index a6e8e9c3865d..b0fcb1d2efdf 100644
--- a/build_docs/packages/cataclysm-dda.section.html
+++ b/build_docs/packages/cataclysm-dda.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="citrix.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/citrix.section.html b/build_docs/packages/citrix.section.html
index 34f187a18281..5f9e025e7853 100644
--- a/build_docs/packages/citrix.section.html
+++ b/build_docs/packages/citrix.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="darwin-builder.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/darwin-builder.section.html b/build_docs/packages/darwin-builder.section.html
index a82cb765db96..75a54c4d6bc8 100644
--- a/build_docs/packages/darwin-builder.section.html
+++ b/build_docs/packages/darwin-builder.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="dlib.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/dlib.section.html b/build_docs/packages/dlib.section.html
index 13e4dab486b2..5654b5288096 100644
--- a/build_docs/packages/dlib.section.html
+++ b/build_docs/packages/dlib.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="eclipse.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/eclipse.section.html b/build_docs/packages/eclipse.section.html
index f9a38e8a8fc1..cd97cc8c446b 100644
--- a/build_docs/packages/eclipse.section.html
+++ b/build_docs/packages/eclipse.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="elm.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/elm.section.html b/build_docs/packages/elm.section.html
index 65b213430fdd..076f7788ce59 100644
--- a/build_docs/packages/elm.section.html
+++ b/build_docs/packages/elm.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="emacs.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/emacs.section.html b/build_docs/packages/emacs.section.html
index b20cec0e3dfc..1bad274c0d6e 100644
--- a/build_docs/packages/emacs.section.html
+++ b/build_docs/packages/emacs.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="etc-files.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/etc-files.section.html b/build_docs/packages/etc-files.section.html
index 2d7b001a9d80..1c580b3cd6c0 100644
--- a/build_docs/packages/etc-files.section.html
+++ b/build_docs/packages/etc-files.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="firefox.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/firefox.section.html b/build_docs/packages/firefox.section.html
index a0c4f56233da..4e0214167cec 100644
--- a/build_docs/packages/firefox.section.html
+++ b/build_docs/packages/firefox.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="fish.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/fish.section.html b/build_docs/packages/fish.section.html
index bed17b4d580e..b52335c0dffb 100644
--- a/build_docs/packages/fish.section.html
+++ b/build_docs/packages/fish.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="fuse.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/fuse.section.html b/build_docs/packages/fuse.section.html
index c98043ac513f..ce194940cbc3 100644
--- a/build_docs/packages/fuse.section.html
+++ b/build_docs/packages/fuse.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="ibus.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/ibus.section.html b/build_docs/packages/ibus.section.html
index 1e10d862236a..62f87e14e63e 100644
--- a/build_docs/packages/ibus.section.html
+++ b/build_docs/packages/ibus.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="kakoune.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/index.html b/build_docs/packages/index.html
index 52da430006a1..5fa169b26bb9 100644
--- a/build_docs/packages/index.html
+++ b/build_docs/packages/index.html
@@ -19,7 +19,7 @@
         <link rel="next" href="cataclysm-dda.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/kakoune.section.html b/build_docs/packages/kakoune.section.html
index fe01caa8a24c..3e3ae51043b0 100644
--- a/build_docs/packages/kakoune.section.html
+++ b/build_docs/packages/kakoune.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="linux.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/linux.section.html b/build_docs/packages/linux.section.html
index 662b7f7d219d..88e1e5d89d93 100644
--- a/build_docs/packages/linux.section.html
+++ b/build_docs/packages/linux.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="locales.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/locales.section.html b/build_docs/packages/locales.section.html
index 1088ec968bb4..d7bf4f7cd3f2 100644
--- a/build_docs/packages/locales.section.html
+++ b/build_docs/packages/locales.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="nginx.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/nginx.section.html b/build_docs/packages/nginx.section.html
index 7ee3e48f567e..6179644fe55d 100644
--- a/build_docs/packages/nginx.section.html
+++ b/build_docs/packages/nginx.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="opengl.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/opengl.section.html b/build_docs/packages/opengl.section.html
index fe3c696960b2..621b41f2bb0a 100644
--- a/build_docs/packages/opengl.section.html
+++ b/build_docs/packages/opengl.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="shell-helpers.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/shell-helpers.section.html b/build_docs/packages/shell-helpers.section.html
index 6fad7e93942e..88dac4ed6065 100644
--- a/build_docs/packages/shell-helpers.section.html
+++ b/build_docs/packages/shell-helpers.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="steam.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/steam.section.html b/build_docs/packages/steam.section.html
index 389dd99eb98f..0cff1b5af9f2 100644
--- a/build_docs/packages/steam.section.html
+++ b/build_docs/packages/steam.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="urxvt.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/urxvt.section.html b/build_docs/packages/urxvt.section.html
index 38e18f319e15..860351b0d824 100644
--- a/build_docs/packages/urxvt.section.html
+++ b/build_docs/packages/urxvt.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="weechat.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/weechat.section.html b/build_docs/packages/weechat.section.html
index c3ce962580bf..6903fdcbe365 100644
--- a/build_docs/packages/weechat.section.html
+++ b/build_docs/packages/weechat.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="xorg.section.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/packages/xorg.section.html b/build_docs/packages/xorg.section.html
index 5f546e036de6..c3744e49b897 100644
--- a/build_docs/packages/xorg.section.html
+++ b/build_docs/packages/xorg.section.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../stdenv/cross-compilation.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/preface.chapter.html b/build_docs/preface.chapter.html
index 4473d89030c7..7d0d241fbb39 100644
--- a/build_docs/preface.chapter.html
+++ b/build_docs/preface.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="stdenv.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/sitemap.xml.gz b/build_docs/sitemap.xml.gz
index 871926fda0176fd9e26eec5d97413bac1e690500..7f1391b29b56875f837da14ffa55068d7d7f249f 100644
GIT binary patch
delta 15
Wcmey)`JIzZzMF%ixL_mOM-~7qZUs;P

delta 15
Wcmey)`JIzZzMF%?C2u3!M-~7pN(CPP

diff --git a/build_docs/stdenv.html b/build_docs/stdenv.html
index 1f13413dcd6f..686561c5ce4c 100644
--- a/build_docs/stdenv.html
+++ b/build_docs/stdenv.html
@@ -19,7 +19,7 @@
         <link rel="next" href="using-nixpkgs.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/stdenv/cross-compilation.chapter.html b/build_docs/stdenv/cross-compilation.chapter.html
index 8366a3b554ac..94d27ff4deaf 100644
--- a/build_docs/stdenv/cross-compilation.chapter.html
+++ b/build_docs/stdenv/cross-compilation.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="meta.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/stdenv/meta.chapter.html b/build_docs/stdenv/meta.chapter.html
index 23c30fbf5637..16cce60c0ed4 100644
--- a/build_docs/stdenv/meta.chapter.html
+++ b/build_docs/stdenv/meta.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="multiple-output.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/stdenv/multiple-output.chapter.html b/build_docs/stdenv/multiple-output.chapter.html
index 0faeb23f9fec..0f74500eea41 100644
--- a/build_docs/stdenv/multiple-output.chapter.html
+++ b/build_docs/stdenv/multiple-output.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="platform-notes.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/stdenv/platform-notes.chapter.html b/build_docs/stdenv/platform-notes.chapter.html
index 9fab1042156f..22802b2435ac 100644
--- a/build_docs/stdenv/platform-notes.chapter.html
+++ b/build_docs/stdenv/platform-notes.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="stdenv.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/stdenv/stdenv.chapter.html b/build_docs/stdenv/stdenv.chapter.html
index 22e2df1001a4..69316b84f6b8 100644
--- a/build_docs/stdenv/stdenv.chapter.html
+++ b/build_docs/stdenv/stdenv.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="../using/configuration.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/using-nixpkgs.html b/build_docs/using-nixpkgs.html
index 34b6ae0acefb..31b94e556fce 100644
--- a/build_docs/using-nixpkgs.html
+++ b/build_docs/using-nixpkgs.html
@@ -19,7 +19,7 @@
         <link rel="next" href="build-helpers/fetchers.chapter.html">
       
       
-      <link rel="icon" href="images/rune.svg">
+      <link rel="icon" href="media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/using/configuration.chapter.html b/build_docs/using/configuration.chapter.html
index c4d2b512028f..4916780a7ada 100644
--- a/build_docs/using/configuration.chapter.html
+++ b/build_docs/using/configuration.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="overlays.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/using/overlays.chapter.html b/build_docs/using/overlays.chapter.html
index 52c7705e8103..d22d4a5b3679 100644
--- a/build_docs/using/overlays.chapter.html
+++ b/build_docs/using/overlays.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="overrides.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/using/overrides.chapter.html b/build_docs/using/overrides.chapter.html
index 3a31569a0ed0..b459fc5d0958 100644
--- a/build_docs/using/overrides.chapter.html
+++ b/build_docs/using/overrides.chapter.html
@@ -19,7 +19,7 @@
         <link rel="next" href="platform-support.chapter.html">
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
diff --git a/build_docs/using/platform-support.chapter.html b/build_docs/using/platform-support.chapter.html
index 1864cce46a4d..a14942cf87e7 100644
--- a/build_docs/using/platform-support.chapter.html
+++ b/build_docs/using/platform-support.chapter.html
@@ -17,7 +17,7 @@
       
       
       
-      <link rel="icon" href="../images/rune.svg">
+      <link rel="icon" href="../media/images/rune.svg">
       <meta name="generator" content="mkdocs-1.5.3, mkdocs-material-9.5.7">
     
     
