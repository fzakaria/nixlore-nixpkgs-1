From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: bump emacs2nix to fix generating duplicated entries
Date: Fri, 02 Aug 2024 17:16:04 +0000
Message-ID: <331821.patch.23417302b94b@nixpkgs.nixlore.dev>
In-Reply-To: <331821@nixpkgs.nixlore.dev>
References: <331821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331821/commits/23417302b94bab7608d5a9f7de4d52e0c9ad26cd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/119586
---
 pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix b/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix
index 130889e03b4c..2879985e4b86 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix
@@ -4,8 +4,8 @@ let
   src = pkgs.fetchFromGitHub {
     owner = "nix-community";
     repo = "emacs2nix";
-    rev = "cf706a3e7a4c56be2d4dc83cc453810dfa023967";
-    hash = "sha256-jVbRcjNNKfuOIz76EMbrQxnKCN9d9C+szrk0zC8DaNE=";
+    rev = "8454f2857252f32621b8022f797fef9b96862204";
+    hash = "sha256-UHHEkY+t/IzWe8jC8bm+p275sKfnL5/v5wbwRDw6FZw=";
     fetchSubmodules = true;
   };
 in
