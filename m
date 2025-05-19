From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] sxwm: re-formatted file
Date: Mon, 19 May 2025 12:09:48 +0000
Message-ID: <408696.patch.23a0bcd31170@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/23a0bcd31170d134b7852f2a2a530e1de1884e35
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxwm/package.nix | 57 ++++++++++++++++----------------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index 4d17cae1a9b0..4eff62d1cd05 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -1,37 +1,36 @@
 {
-	lib,
-	stdenv,
-	fetchFromGitHub,
-	libX11,
-	libXinerama,
-	libXcursor,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libX11,
+  libXinerama,
+  libXcursor,
 }:
 
 stdenv.mkDerivation rec {
-	pname = "sxwm";
-	version = "1.5";
+  pname = "sxwm";
+  version = "1.5";
 
-	src = fetchFromGitHub {
-		owner = "uint23";
-		repo = "sxwm";
-		rev = "v${version}";
-		sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
-	};
+  src = fetchFromGitHub {
+    owner = "uint23";
+    repo = "sxwm";
+    rev = "v${version}";
+    sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
+  };
 
-	buildInputs = [
-		libX11
-		libXinerama
-		libXcursor
-	];
+  buildInputs = [
+    libX11
+    libXinerama
+    libXcursor
+  ];
 
-	installPhase = "make install PREFIX=$out";
+  installPhase = "make install PREFIX=$out";
 
-	meta = with lib; {
-		homepage = "https://github.com/uint23/sxwm";
-		description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
-		license = licenses.mit;
-		maintainers = [ maintainers.Xano-verse ];
-		platforms = platforms.unix;
-	};
-}	
-	
+  meta = with lib; {
+    homepage = "https://github.com/uint23/sxwm";
+    description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
+    license = licenses.mit;
+    maintainers = [ maintainers.Xano-verse ];
+    platforms = platforms.unix;
+  };
+}
