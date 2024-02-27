From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tart: 2.6.0 -> 2.6.1
Date: Tue, 27 Feb 2024 21:01:26 +0000
Message-ID: <291920.patch.66ff40183b3c@nixpkgs.nixlore.dev>
In-Reply-To: <291920@nixpkgs.nixlore.dev>
References: <291920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291920/commits/66ff40183b3cfb56a716c7970aab919f45193a9d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index fd46baba6fce..524679d7f99c 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchurl {
       url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
-      hash = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
+      hash = "sha256-N/g2oSOiFyXj+FM4xDOKhM0pOs3xcRNkBPQFRIU9c1s=";
   };
   sourceRoot = ".";
 
