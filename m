From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.elpaca: 0-unstable-2025-01-25 -> 0-unstable-2025-02-07
Date: Fri, 07 Feb 2025 21:36:54 +0000
Message-ID: <380199.patch.c98fe04d8722@nixpkgs.nixlore.dev>
In-Reply-To: <380199@nixpkgs.nixlore.dev>
References: <380199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380199/commits/c98fe04d87222834a9941d662addb2da88005c01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/elpaca/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
index caf2d4a2c8bc..df1414d8c4d6 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "elpaca";
-  version = "0-unstable-2025-01-25";
+  version = "0-unstable-2025-02-07";
 
   src = fetchFromGitHub {
     owner = "progfolio";
     repo = "elpaca";
-    rev = "db2fd7258ff69fe2d100888cb8d92cf3bf94d465";
-    hash = "sha256-SseY0iU3D3cloKZy6xPp8QT0H1Cu2uGiiVG6rXq/UHg=";
+    rev = "9cd26d91193fea631c25484109d04c54ad8f0188";
+    hash = "sha256-Mr5uBXvtFfBnrMqnnsgStHvmcyzqpHKdovvH3xb6RBE=";
   };
 
   nativeBuildInputs = [ git ];
