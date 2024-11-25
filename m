From: "oli" <35699052+olifloof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozette: include psf files in the package
Date: Mon, 25 Nov 2024 21:30:52 +0000
Message-ID: <359122.patch.3171b384a03e@nixpkgs.nixlore.dev>
In-Reply-To: <359122@nixpkgs.nixlore.dev>
References: <359122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359122/commits/3171b384a03e984ede4e62f47bb6a94adf55b9ca
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index a198a9c63b0d..d85ef73f749b 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -16,6 +16,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.otf -t $out/share/fonts/opentype
     install -Dm644 *.bdf -t $out/share/fonts/misc
     install -Dm644 *.otb -t $out/share/fonts/misc
+    install -Dm644 *.psf -t $out/share/fonts/misc
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
 
