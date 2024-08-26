From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scotch: split outputs
Date: Mon, 26 Aug 2024 21:35:20 +0000
Message-ID: <337565.patch.84defedf7ede@nixpkgs.nixlore.dev>
In-Reply-To: <337565@nixpkgs.nixlore.dev>
References: <337565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337565/commits/84defedf7edec6803d632481cd9e0e2cd362350e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scotch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index c06276883090..62b4d917fa1f 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XXkVwTr8cbYfzXWWkPERTmjfE86JHUUuU6yxjp9k6II=";
   };
 
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ];
+
   nativeBuildInputs = [
     cmake
     gfortran
