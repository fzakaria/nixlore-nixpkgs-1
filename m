From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genimage: 18 -> 19
Date: Sat, 05 Jul 2025 12:47:30 +0000
Message-ID: <422701.patch.a21264f424a6@nixpkgs.nixlore.dev>
In-Reply-To: <422701@nixpkgs.nixlore.dev>
References: <422701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422701/commits/a21264f424a682dde23b458f89f4796d37e78bab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genimage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/genimage/package.nix b/pkgs/by-name/ge/genimage/package.nix
index 6725fa71abf3..6adf17d90a90 100644
--- a/pkgs/by-name/ge/genimage/package.nix
+++ b/pkgs/by-name/ge/genimage/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "genimage";
-  version = "18";
+  version = "19";
 
   src = fetchurl {
     url = "https://public.pengutronix.de/software/genimage/genimage-${version}.tar.xz";
-    sha256 = "sha256-68P4hsTYAGTdbG1ePC6Y5aZwB4JkEIzi+Jraii4T/t0=";
+    sha256 = "sha256-fsT8uGVmKosv8gKEgZBE/6hBN788oW+3SXASkbwB8Qg=";
   };
 
   nativeBuildInputs = [
