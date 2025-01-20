From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] eb-garamond: remove metadata
Date: Mon, 20 Jan 2025 12:22:50 +0000
Message-ID: <375307.patch.a4d19e792934@nixpkgs.nixlore.dev>
In-Reply-To: <375307@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307/commits/a4d19e7929345afed2383d3dfdfaf0e2433e0b83
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/eb-garamond/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index ee7791129240..ef42a95fd906 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -39,8 +39,6 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 build/*.otf  -t $out/share/fonts/opentype
     install -Dm644 build/*.woff -t $out/share/fonts/woff
 
-    install -Dm644 Changes README.markdown README.xelualatex -t $out/share/doc/${pname}-${version}
-
     runHook postInstall
   '';
 
