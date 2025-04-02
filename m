From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] openrw: add missing libX11
Date: Wed, 02 Apr 2025 14:20:25 +0000
Message-ID: <395499.patch.0c7a4df27940@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/0c7a4df2794059174e103984e1b155d65cb1feb8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index c169f5c76e03..8a17cc5f6e20 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -16,6 +16,7 @@
   libGL,
   libGLU,
   libmad,
+  libX11,
   openal,
 
   unstableGitUpdater,
@@ -52,6 +53,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libmad
+    libX11
     openal
   ];
 
