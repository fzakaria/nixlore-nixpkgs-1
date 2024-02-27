From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tart: 2.7.0 -> 2.7.1
Date: Tue, 27 Feb 2024 21:01:28 +0000
Message-ID: <291920.patch.5b66e9129415@nixpkgs.nixlore.dev>
In-Reply-To: <291920@nixpkgs.nixlore.dev>
References: <291920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291920/commits/5b66e912941513acd2e164534c59275881dcfff6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index 231930cdfd40..f5f8d5058276 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchurl {
       url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
-      hash = "sha256-4PuAq8db/sRLH0raM85tbonE/AZkWs67g96jzx88Pro=";
+      hash = "sha256-MwcMKTR4MgYsteZnqCumXapFGj2eBxYxl8DKT5pDGtk=";
   };
   sourceRoot = ".";
 
