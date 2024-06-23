From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: 29.3 -> 29.4
Date: Sun, 23 Jun 2024 07:28:52 +0000
Message-ID: <321921.patch.77d1f9eabed1@nixpkgs.nixlore.dev>
In-Reply-To: <321921@nixpkgs.nixlore.dev>
References: <321921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321921/commits/77d1f9eabed16320747a5a80f66dcca8161f581e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mail.gnu.org/archive/html/emacs-devel/2024-06/msg00695.html
(cherry picked from commit 25bc4a5a200c75bc5fdc75e0687e48a6bac5a49b)
---
 pkgs/applications/editors/emacs/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index c8f80ef9fe6c..a42e5a96810d 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -98,10 +98,10 @@ in
 
   emacs29 = import ./make-emacs.nix (mkArgs {
     pname = "emacs";
-    version = "29.3";
+    version = "29.4";
     variant = "mainline";
-    rev = "29.3";
-    hash = "sha256-4yN81djeKb9Hlr6MvaDdXqf4XOl0oolXEYGqkA+KUO0=";
+    rev = "29.4";
+    hash = "sha256-FCP6ySkN9mAdp2T09n6foS2OciqZXc/54guRZ0B4Z2s=";
   });
 
   emacs28-macport = import ./make-emacs.nix (mkArgs {
