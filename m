From: "vinicius" <viniciusvilela19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] microsoft-edge: add maintainer leleuvilela
Date: Tue, 10 Jun 2025 08:13:10 +0000
Message-ID: <415517.patch.74dbda3746c5@nixpkgs.nixlore.dev>
In-Reply-To: <415517@nixpkgs.nixlore.dev>
References: <415517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415517/commits/74dbda3746c51b1b24ce095191db85a1dcda39d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c02eb62cbf0778db8ab7901cd21f4e8cdafd2f0d)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 05c8c8727a54..ee4ade1c3ab9 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -291,6 +291,7 @@ stdenv.mkDerivation (finalAttrs: {
       ulrikstrid
       emaryn
       maeve-oake
+      leleuvilela
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
