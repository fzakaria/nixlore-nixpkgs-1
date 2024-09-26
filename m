From: "Alex Yao" <33379584+alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
Date: Thu, 26 Sep 2024 05:17:20 +0000
Message-ID: <344580.patch.5e1e938d40e8@nixpkgs.nixlore.dev>
In-Reply-To: <344580@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580/commits/5e1e938d40e804a18abd430804f83091f5ac5830
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 .../koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
index 864b782bfb31..1648de05035a 100644
--- a/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
+++ b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
@@ -9,8 +9,8 @@ Subject: [PATCH 1/2] plasmastyle.cpp: Use relative path
 
 diff --git a/src/plasmastyle.cpp b/src/plasmastyle.cpp
 index a266150..c86fd20 100644
---- a/src/plasmastyle.cpp
-+++ b/src/plasmastyle.cpp
+--- a/src/plugins/plasmastyle.cpp
++++ b/src/plugins/plasmastyle.cpp
 @@ -8,7 +8,7 @@ PlasmaStyle::PlasmaStyle()
  void PlasmaStyle::setPlasmaStyle(QString plasmaStyle)
  {
