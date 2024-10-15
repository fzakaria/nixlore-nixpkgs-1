From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.3.0-unstable-2024-10-13 -> 0.3.0-unstable-2024-10-14
Date: Tue, 15 Oct 2024 02:58:51 +0000
Message-ID: <348663.patch.68ef45a75952@nixpkgs.nixlore.dev>
In-Reply-To: <348663@nixpkgs.nixlore.dev>
References: <348663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348663/commits/68ef45a759525d61684d7fb61e3912dbcb535469
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 56a0b85b4256..9c751d267334 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation {
   pname = "shadps4";
-  version = "0.3.0-unstable-2024-10-13";
+  version = "0.3.0-unstable-2024-10-14";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "bd9f82df94847b4a5f3d2676ae938f064505c992";
-    hash = "sha256-Z4+hHq2VI4wA1D72dBI7Lt++Rm3q0svjF6AialXxM0k=";
+    rev = "09725bd921088b73746605e672abf6ff40171880";
+    hash = "sha256-NtIiqmiZ1iCciMjT1cL7ONWxNHRO/0bci/thLrcORjo=";
     fetchSubmodules = true;
   };
 
