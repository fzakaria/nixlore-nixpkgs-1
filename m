From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-continuwuity: enable direct_tls build feature
Date: Fri, 06 Jun 2025 00:49:47 +0000
Message-ID: <414379.patch.00ddaf3cad7a@nixpkgs.nixlore.dev>
In-Reply-To: <414379@nixpkgs.nixlore.dev>
References: <414379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414379/commits/00ddaf3cad7af992b8603006cf28f3e7d8809280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e3dae0cce9cd9cf8e78dc619e3104333d48c661)
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 9e7f86cd936d..8ace6e4d0edf 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -71,6 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures =
     [
       "brotli_compression"
+      "direct_tls"
       "element_hacks"
       "gzip_compression"
       "media_thumbnail"
