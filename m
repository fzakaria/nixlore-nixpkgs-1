From: "udontur" <h@hadrian.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ossdmk: fix 1.0.2 code formatting
Date: Mon, 21 Apr 2025 09:22:12 +0000
Message-ID: <400495.patch.f7ba17e13dd9@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/f7ba17e13dd9206f89a2cd8356a95bb9686ad142
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ossdmk/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
index 8fe1bad67181..6a9311f049bb 100644
--- a/pkgs/by-name/os/ossdmk/package.nix
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -16,11 +16,9 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-  runHook preInstall
-
+    runHook preInstall
     install -Dm755 ./ossdmk $out/bin/ossdmk
-  
-  runHook postInstall
+    runHook postInstall
   '';
 
   meta = {
