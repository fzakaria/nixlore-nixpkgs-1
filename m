From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-02 -> 1.0-unstable-2024-08-11
Date: Mon, 12 Aug 2024 12:18:50 +0000
Message-ID: <334124.patch.02726a69c9f3@nixpkgs.nixlore.dev>
In-Reply-To: <334124@nixpkgs.nixlore.dev>
References: <334124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334124/commits/02726a69c9f3fb9c85d9a994cd2875b98ac1b286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/consult-gh/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
index 03adc5fd1f78..7b6c33915d7c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
@@ -12,13 +12,13 @@
 
 melpaBuild {
   pname = "consult-gh";
-  version = "1.0-unstable-2024-08-02";
+  version = "1.0-unstable-2024-08-11";
 
   src = fetchFromGitHub {
     owner = "armindarvish";
     repo = "consult-gh";
-    rev = "e12b24e68116ac6c171d628c547c017458d6aa2b";
-    hash = "sha256-skZkpYUWncGUf9k0IfEq3LAqDXHIfCJJ3p3b3ey+Rks=";
+    rev = "640d4b9c71aa6dfff4f29c0207cc02316f1d61c8";
+    hash = "sha256-hFHex4cUAP1U5aK1bfa+va1jiWS8tRqtnMGxr17NWio=";
   };
 
   packageRequires = [
