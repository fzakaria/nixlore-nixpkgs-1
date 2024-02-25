From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] liboprf: init at 0.2.0
Date: Sun, 25 Feb 2024 14:57:56 +0000
Message-ID: <291370.patch.e850b10ec999@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/e850b10ec9998d93747359b54676f8752baf4864
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liboprf/default.nix | 1 +
 pkgs/top-level/all-packages.nix                | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/liboprf/default.nix b/pkgs/development/libraries/liboprf/default.nix
index 3f17c8941cb2..f32ca8768de1 100644
--- a/pkgs/development/libraries/liboprf/default.nix
+++ b/pkgs/development/libraries/liboprf/default.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
     description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
     homepage = "https://github.com/stef/liboprf";
     license = licenses.lgpl3;
+    maintainer = [ gepardgame ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afd7b9b2eb4b..136b281288f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22651,6 +22651,8 @@ with pkgs;
 
   libnats-c = callPackage ../development/libraries/libnats-c { };
 
+  liboprf = callPackage ../development/libraries/liboprf { };
+
   liburing = callPackage ../development/libraries/liburing { };
 
   librseq = callPackage ../development/libraries/librseq { };
