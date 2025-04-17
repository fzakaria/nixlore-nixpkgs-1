From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rhdf5filters: updated patch
Date: Thu, 17 Apr 2025 06:45:37 +0000
Message-ID: <399400.patch.f68603bec0ab@nixpkgs.nixlore.dev>
In-Reply-To: <399400@nixpkgs.nixlore.dev>
References: <399400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399400/commits/f68603bec0abbdbffb3df53343e9a4e73204e8df
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/patches/rhdf5filters.patch        | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/patches/rhdf5filters.patch b/pkgs/development/r-modules/patches/rhdf5filters.patch
index da3b92f4cb0e..ea2362258edf 100644
--- a/pkgs/development/r-modules/patches/rhdf5filters.patch
+++ b/pkgs/development/r-modules/patches/rhdf5filters.patch
@@ -1,13 +1,12 @@
 diff --git a/src/Makevars.in b/src/Makevars.in
-index 3e55470..656eae4 100644
 --- a/src/Makevars.in
 +++ b/src/Makevars.in
-@@ -15,7 +15,7 @@ export PKG_CXXPICFLAGS=@CXXPICFLAGS@
- export RANLIB=@RANLIB@
- export MAKE=@MAKE@
- export AR=@AR@
--export PKG_CPPFLAGS=@CPPFLAGS@ -I"@RHDF5_INCLUDE@"
-+export PKG_CPPFLAGS=@CPPFLAGS@
- export PKG_LDFLAGS=@LDFLAGS@
- 
+@@ -15,7 +15,7 @@ RANLIB := @RANLIB@
+ MAKE := @MAKE@
+ AR := @AR@
+-PKG_CPPFLAGS := @CPPFLAGS@ -I"@RHDF5_INCLUDE@"
++PKG_CPPFLAGS := @CPPFLAGS@
+ PKG_LDFLAGS := @LDFLAGS@
+ export
+
  all: copying $(SHLIB)
