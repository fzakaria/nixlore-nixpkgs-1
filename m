From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] folly: use Ninja
Date: Mon, 18 Nov 2024 08:24:37 +0000
Message-ID: <356895.patch.52a456a441ef@nixpkgs.nixlore.dev>
In-Reply-To: <356895@nixpkgs.nixlore.dev>
References: <356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356895/commits/52a456a441ef9f01daffcc929cf8fbae162423df
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eca60c841c4bd7e33ae89055f81ded06c059d2f1)
---
 pkgs/by-name/fo/folly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index a95eebe71317..94fdacf323a4 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
 
   cmake,
+  ninja,
   pkg-config,
 
   boost,
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
   ];
 
