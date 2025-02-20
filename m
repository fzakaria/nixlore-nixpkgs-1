From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] emacsPackages.notdeft: remove strictDeps
Date: Thu, 20 Feb 2025 03:45:07 +0000
Message-ID: <383547.patch.6abb29dfed9e@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/6abb29dfed9e481f32c0ebaa0dd971208c84b870
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is true by default[1] now.

[1]: https://github.com/NixOS/nixpkgs/pull/379256
---
 .../emacs/elisp-packages/manual-packages/notdeft/package.nix    | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
index 055c09a05f61..1e9a634f447f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -42,8 +42,6 @@ melpaBuild {
      ${lib.optionalString withIvy ''"extras/notdeft-ivy.el"''})
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
