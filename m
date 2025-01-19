From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmseqs2: 16-747c6 -> 17-b804f
Date: Sun, 19 Jan 2025 04:22:58 +0000
Message-ID: <374958.patch.44d7582698a1@nixpkgs.nixlore.dev>
In-Reply-To: <374958@nixpkgs.nixlore.dev>
References: <374958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374958/commits/44d7582698a1b2c998a957e28558bf45e9c034fd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soedinglab/mmseqs2/compare/refs/tags/16-747c6...17-b804f

Changelog: https://github.com/soedinglab/MMseqs2/releases/tag/17-b804f
---
 pkgs/by-name/mm/mmseqs2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
index f54142213e11..fe4dae8f2547 100644
--- a/pkgs/by-name/mm/mmseqs2/package.nix
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -26,13 +26,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmseqs2";
-  version = "16-747c6";
+  version = "17-b804f";
 
   src = fetchFromGitHub {
     owner = "soedinglab";
     repo = "mmseqs2";
     tag = finalAttrs.version;
-    hash = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
+    hash = "sha256-nmvFoW+Ey18NcM2w14Ak/3D/Kic52Vka/RxvBd0YoKI=";
   };
 
   nativeBuildInputs =
