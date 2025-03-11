From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] otf2: split doc output
Date: Tue, 11 Mar 2025 00:12:16 +0000
Message-ID: <388855.patch.a7230f64b370@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855/commits/a7230f64b370d91fa972e9c8c41a5acca37c9167
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otf2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otf2/package.nix b/pkgs/by-name/ot/otf2/package.nix
index ce73099f4015..12593de5b110 100644
--- a/pkgs/by-name/ot/otf2/package.nix
+++ b/pkgs/by-name/ot/otf2/package.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "lib"
+    "doc"
   ];
 
   src = fetchurl {
