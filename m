From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: 0-unstable-2024-11-29 -> 0-unstable-2025-04-28
Date: Tue, 10 Jun 2025 00:48:50 +0000
Message-ID: <415453.patch.02ce9cba7e5e@nixpkgs.nixlore.dev>
In-Reply-To: <415453@nixpkgs.nixlore.dev>
References: <415453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415453/commits/02ce9cba7e5ec455c16baba59733b023288e5017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index 2aa573fe7e41..fcc52fd518c8 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -19,13 +19,13 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
-  version = "0-unstable-2024-11-29";
+  version = "0-unstable-2025-04-28";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "701f13107fda71195ab76a7f9f51ed45ce4ec728";
-    sha256 = "sha256-Uusj5nkLyOiPI0mAdlykBDNEzHWE+tU/kUhVYzwjhOY=";
+    rev = "4b2bce7ffbb5777c40056784f7b6296037cebf29";
+    sha256 = "sha256-51IY07zasifeCMpW5RZ5x97JComBEddILwGpz/osEDs=";
   };
 
   cmakeFlags = [
