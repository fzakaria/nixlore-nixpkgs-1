From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stb: unstable-2023-01-29->unstable-2024-11-09
Date: Thu, 06 Feb 2025 10:20:34 +0000
Message-ID: <379799.patch.dcc1954899b1@nixpkgs.nixlore.dev>
In-Reply-To: <379799@nixpkgs.nixlore.dev>
References: <379799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379799/commits/dcc1954899b1e866ce47c2099ec25d8dd5e3df37
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index 40b79f6259bc..f0612c37adf9 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "stb";
-  version = "unstable-2023-01-29";
+  version = "unstable-2024-11-09";
 
   src = fetchFromGitHub {
     owner = "nothings";
     repo = "stb";
-    rev = "5736b15f7ea0ffb08dd38af21067c314d6a3aae9";
-    hash = "sha256-s2ASdlT3bBNrqvwfhhN6skjbmyEnUgvNOrvhgUSRj98=";
+    rev = "5c205738c191bcb0abc65c4febfa9bd25ff35234";
+    hash = "sha256-JeVkoaGZnxSE3EAIwImz/ArPcOee2++5Q8c3mwfLCr0=";
   };
 
   nativeBuildInputs = [ copyPkgconfigItems ];
