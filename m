From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.charon: 2026.12.06 -> 2026.12.11
Date: Sat, 12 Dec 2026 15:54:14 +0000
Message-ID: <601407.patch.eb60b13c0969@nixpkgs.nixlore.dev>
In-Reply-To: <601407@nixpkgs.nixlore.dev>
References: <601407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601407/commits/eb60b13c0969961e0353cf2a315c5c738cb2b07d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 74117a06da43..d2bb990a2791 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -19,14 +19,14 @@
 
 buildDunePackage (finalAttrs: {
   pname = "charon";
-  version = "2026.12.06";
+  version = "2026.12.11";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AeneasVerif";
     repo = "charon";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-5UTpmGmFgsDZyP0LtpBZfgGsGHpuprT27xPMeS3v/xE=";
+    hash = "sha256-bqhBrsLWrhmLm8mKv5XI/DwQZ58traNLFAbaVuYAMq0=";
   };
 
   propagatedBuildInputs = [
