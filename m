From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kdePackages.calligra: format with nixfmt-rfc-style
Date: Fri, 27 Sep 2024 18:56:16 +0000
Message-ID: <344930.patch.5bcdd2ec4418@nixpkgs.nixlore.dev>
In-Reply-To: <344930@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930/commits/5bcdd2ec4418132a4c1568f27c7985cee6eda926
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intermediate commit to facilitate review.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/kde/misc/calligra/default.nix | 164 +++++++++++++++++++++++++----
 1 file changed, 142 insertions(+), 22 deletions(-)

diff --git a/pkgs/kde/misc/calligra/default.nix b/pkgs/kde/misc/calligra/default.nix
index 611336b8a908..fb0b662e9a36 100644
--- a/pkgs/kde/misc/calligra/default.nix
+++ b/pkgs/kde/misc/calligra/default.nix
@@ -1,14 +1,73 @@
-{ mkDerivation, lib, fetchpatch, fetchurl, extra-cmake-modules, kdoctools
-, boost, qtwebkit, qtx11extras, shared-mime-info
-, breeze-icons, kactivities, karchive, kcodecs, kcompletion, kconfig, kconfigwidgets
-, kcoreaddons, kdbusaddons, kdiagram, kguiaddons, khtml, ki18n
-, kiconthemes, kitemviews, kjobwidgets, kcmutils, kdelibs4support, kio, kross
-, knotifications, knotifyconfig, kparts, ktextwidgets, kwallet, kwidgetsaddons
-, kwindowsystem, kxmlgui, sonnet, threadweaver
-, kcontacts, akonadi, akonadi-calendar, akonadi-contacts
-, eigen, git, gsl, ilmbase, kproperty, kreport, lcms2, marble, pcre, libgit2, libodfgen
-, librevenge, libvisio, libwpd, libwpg, libwps, okular, openexr, openjpeg, phonon
-, poppler, pstoedit, qca-qt5, vc, fontconfig
+{
+  mkDerivation,
+  lib,
+  fetchpatch,
+  fetchurl,
+  extra-cmake-modules,
+  kdoctools,
+  boost,
+  qtwebkit,
+  qtx11extras,
+  shared-mime-info,
+  breeze-icons,
+  kactivities,
+  karchive,
+  kcodecs,
+  kcompletion,
+  kconfig,
+  kconfigwidgets,
+  kcoreaddons,
+  kdbusaddons,
+  kdiagram,
+  kguiaddons,
+  khtml,
+  ki18n,
+  kiconthemes,
+  kitemviews,
+  kjobwidgets,
+  kcmutils,
+  kdelibs4support,
+  kio,
+  kross,
+  knotifications,
+  knotifyconfig,
+  kparts,
+  ktextwidgets,
+  kwallet,
+  kwidgetsaddons,
+  kwindowsystem,
+  kxmlgui,
+  sonnet,
+  threadweaver,
+  kcontacts,
+  akonadi,
+  akonadi-calendar,
+  akonadi-contacts,
+  eigen,
+  git,
+  gsl,
+  ilmbase,
+  kproperty,
+  kreport,
+  lcms2,
+  marble,
+  pcre,
+  libgit2,
+  libodfgen,
+  librevenge,
+  libvisio,
+  libwpd,
+  libwpg,
+  libwps,
+  okular,
+  openexr,
+  openjpeg,
+  phonon,
+  poppler,
+  pstoedit,
+  qca-qt5,
+  vc,
+  fontconfig,
 # TODO: package Spnav, m2mml LibEtonyek, Libqgit2
 }:
 
@@ -53,17 +112,72 @@ mkDerivation rec {
       --replace 'CMAKE_CXX_STANDARD 11' 'CMAKE_CXX_STANDARD 17'
   '';
 
-  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
 
   buildInputs = [
-    boost qtwebkit qtx11extras shared-mime-info
-    kactivities karchive kcodecs kcompletion kconfig kconfigwidgets kcoreaddons
-    kdbusaddons kdiagram kguiaddons khtml ki18n kiconthemes kitemviews
-    kjobwidgets kcmutils kdelibs4support kio kross knotifications knotifyconfig kparts
-    ktextwidgets kwallet kwidgetsaddons kwindowsystem kxmlgui sonnet threadweaver
-    kcontacts akonadi akonadi-calendar akonadi-contacts
-    eigen git gsl ilmbase kproperty kreport lcms2 marble pcre libgit2 libodfgen librevenge
-    libvisio libwpd libwpg libwps okular openexr openjpeg phonon poppler qca-qt5 vc
+    boost
+    qtwebkit
+    qtx11extras
+    shared-mime-info
+    kactivities
+    karchive
+    kcodecs
+    kcompletion
+    kconfig
+    kconfigwidgets
+    kcoreaddons
+    kdbusaddons
+    kdiagram
+    kguiaddons
+    khtml
+    ki18n
+    kiconthemes
+    kitemviews
+    kjobwidgets
+    kcmutils
+    kdelibs4support
+    kio
+    kross
+    knotifications
+    knotifyconfig
+    kparts
+    ktextwidgets
+    kwallet
+    kwidgetsaddons
+    kwindowsystem
+    kxmlgui
+    sonnet
+    threadweaver
+    kcontacts
+    akonadi
+    akonadi-calendar
+    akonadi-contacts
+    eigen
+    git
+    gsl
+    ilmbase
+    kproperty
+    kreport
+    lcms2
+    marble
+    pcre
+    libgit2
+    libodfgen
+    librevenge
+    libvisio
+    libwpd
+    libwpg
+    libwps
+    okular
+    openexr
+    openjpeg
+    phonon
+    poppler
+    qca-qt5
+    vc
     fontconfig
   ];
 
@@ -86,8 +200,14 @@ mkDerivation rec {
       vector graphics.
     '';
     homepage = "https://www.calligra.org/";
-    maintainers = with maintainers; [ ebzzry zraexy ];
+    maintainers = with maintainers; [
+      ebzzry
+      zraexy
+    ];
     platforms = platforms.linux;
-    license = with licenses; [ gpl2 lgpl2 ];
+    license = with licenses; [
+      gpl2
+      lgpl2
+    ];
   };
 }
