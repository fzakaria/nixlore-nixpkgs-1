From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.30.0 -> 4.32.0
Date: Fri, 11 Dec 2026 11:50:06 +0000
Message-ID: <600750.patch.fbada1f5b60c@nixpkgs.nixlore.dev>
In-Reply-To: <600750@nixpkgs.nixlore.dev>
References: <600750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600750/commits/fbada1f5b60c33fa1adf51e5fc424d987cf57612
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8faca0c8f332af15fd5bab77c4e9b81b39d0ae48)
---
 pkgs/by-name/le/ledger-live-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index 87b0a9fa8568..a84a4506fad1 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ledger-live-desktop";
-  version = "4.30.0";
+  version = "4.32.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-ca8hz4LmMzxbwtE7cD2M8gUMad0E21J2r6ElyEb8yyk=";
+    hash = "sha256-XLbE9eJUbFy8gaC2anmbjXqs3adsg8b274L4fo0gO/w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
