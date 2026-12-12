From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unconvert: 0-unstable-2026-08-16 -> 0-unstable-2026-10-20
Date: Sat, 12 Dec 2026 14:34:42 +0000
Message-ID: <601377.patch.b6b083cc38a9@nixpkgs.nixlore.dev>
In-Reply-To: <601377@nixpkgs.nixlore.dev>
References: <601377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601377/commits/b6b083cc38a9ab730666fb442471483cdab82ede
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unconvert/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unconvert/package.nix b/pkgs/by-name/un/unconvert/package.nix
index 4baef62f1d91..ac3f0d0566f6 100644
--- a/pkgs/by-name/un/unconvert/package.nix
+++ b/pkgs/by-name/un/unconvert/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "unconvert";
-  version = "0-unstable-2026-08-16";
+  version = "0-unstable-2026-10-20";
 
   src = fetchFromGitHub {
     owner = "mdempsky";
     repo = "unconvert";
-    rev = "33842c47157aa10fcb7bf53e7f67e1bad15b0ecc";
-    hash = "sha256-cxjMdxB1W5HlTZ5MDithCpg5kS0N32uIvm0/Eik6l6k=";
+    rev = "975dd2843474121025ccaa28c69ff5a77befacbc";
+    hash = "sha256-dJs36U1H1N4Pm0vQQwn/jAM6UfqB1dPcU+DgPBChfBM=";
   };
 
-  vendorHash = "sha256-l4DAb6TziWjGbQ6AS6l2wH6VLTuOS5MJiXx+pp1JKk4=";
+  vendorHash = "sha256-lAmmhM+cmZzyL18UL66Jq2GpFJJ/F97B7/jxhKmdjDE=";
 
   ldflags = [
     "-s"
