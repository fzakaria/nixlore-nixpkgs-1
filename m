From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.jax: remove outdated longDescription
Date: Sun, 19 Jan 2025 23:09:31 +0000
Message-ID: <375186.patch.17b79646e264@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186/commits/17b79646e2648e36d234021233ce8c8bc342cd75
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 99154a8ea86a..25e39e72d125 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -194,10 +194,6 @@ buildPythonPackage rec {
 
   meta = {
     description = "Source-built JAX frontend: differentiate, compile, and transform Numpy code";
-    longDescription = ''
-      This is the JAX frontend package, it's meant to be used together with one of the jaxlib implementations,
-      e.g. `python3Packages.jaxlib`, `python3Packages.jaxlib-bin`, or `python3Packages.jaxlibWithCuda`.
-    '';
     homepage = "https://github.com/google/jax";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
