From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpart: 1.6.0 -> 1.7.0
Date: Mon, 27 Jan 2025 00:50:45 +0000
Message-ID: <377176.patch.c91c0b550cb4@nixpkgs.nixlore.dev>
In-Reply-To: <377176@nixpkgs.nixlore.dev>
References: <377176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377176/commits/c91c0b550cb4079a2c68f2222c2cb98b056fbbd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fpart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fpart/package.nix b/pkgs/by-name/fp/fpart/package.nix
index e026291b47b4..ab74de18d983 100644
--- a/pkgs/by-name/fp/fpart/package.nix
+++ b/pkgs/by-name/fp/fpart/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fpart";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "martymac";
     repo = "fpart";
     rev = "fpart-${version}";
-    sha256 = "sha256-kAvGLd5W633fRS+qVD/yclreFfcauyLygQGtzv7AP24=";
+    sha256 = "sha256-BQGSKDSuK2iB0o2v8I+XOwhYtU/0QtMevt4pgIfRhNQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
