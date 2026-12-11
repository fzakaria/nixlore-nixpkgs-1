From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfold: 1.0.5 -> 1.0.7
Date: Fri, 11 Dec 2026 13:09:51 +0000
Message-ID: <600792.patch.1eb9449c6cea@nixpkgs.nixlore.dev>
In-Reply-To: <600792@nixpkgs.nixlore.dev>
References: <600792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600792/commits/1eb9449c6ceaecd082876fc4513ff60e1a6f1d6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211130951.22pxBO1n4p8MpyQAbQz3zm6G-2cMHrdsKtCpidK84wA@z>

---
 pkgs/by-name/un/unfold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
index 5a80e331b362..717908621383 100644
--- a/pkgs/by-name/un/unfold/package.nix
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unfold";
-  version = "1.0.5";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "unfold";
     tag = finalAttrs.version;
-    hash = "sha256-f8NRlra52qp0+Qm6BEt++p2OyYt8Aw70r4HlZl2+O8I=";
+    hash = "sha256-2cBRARuGCoG/9O9U2v8fA4uSK1ff532TDvr5pkpqtak=";
   };
 
   strictDeps = true;
