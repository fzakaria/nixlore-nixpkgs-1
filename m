From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.wat-mode: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 13:28:43 +0000
Message-ID: <327918.patch.9c956a0eb388@nixpkgs.nixlore.dev>
In-Reply-To: <327918@nixpkgs.nixlore.dev>
References: <327918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327918/commits/9c956a0eb388333bf9dbb512dcf9c70be54062eb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/wat-mode/default.nix     | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
index fd06bcdecab0..4f5ff8535bdb 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
@@ -1,6 +1,10 @@
 # Manually packaged until it is upstreamed to melpa
 # See https://github.com/devonsparks/wat-mode/issues/1
-{ lib, melpaBuild, fetchFromGitHub }:
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+}:
 
 melpaBuild {
   pname = "wat-mode";
