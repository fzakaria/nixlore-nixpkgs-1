From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.codeium: remove unneeded buildInputs
Date: Wed, 17 Jul 2024 13:22:29 +0000
Message-ID: <327916.patch.4a12b7dc166d@nixpkgs.nixlore.dev>
In-Reply-To: <327916@nixpkgs.nixlore.dev>
References: <327916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327916/commits/4a12b7dc166da1c8347dfd291ac251ed7e205634
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/codeium/default.nix     | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
index 30197933534b..69c4cc1a72dd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
@@ -9,7 +9,6 @@ melpaBuild {
     rev = "1.6.13";
     hash = "sha256-CjT21GhryO8/iM0Uzm/s/I32WqVo4M3tSlHC06iEDXA=";
   };
-  buildInputs = [ pkgs.codeium ];
 
   patches = [
     (substituteAll {
