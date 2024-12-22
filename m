From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs30: 30.0.92 -> 30.0.93
Date: Sun, 22 Dec 2024 18:14:09 +0000
Message-ID: <367419.patch.0f1c7c4bfdae@nixpkgs.nixlore.dev>
In-Reply-To: <367419@nixpkgs.nixlore.dev>
References: <367419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367419/commits/0f1c7c4bfdae38e8f7dd5f7f0f6617a70ada213f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://lists.gnu.org/archive/html/emacs-devel/2024-12/msg00869.html

diff: https://github.com/emacs-mirror/emacs/compare/emacs-30.0.92...emacs-30.0.93
(cherry picked from commit 4a80300bc965adbad890aaa1875636a52e95eed5)
---
 pkgs/applications/editors/emacs/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index f197a0d1d09c..30b00af8da9e 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -146,10 +146,10 @@ in
 
   emacs30 = import ./make-emacs.nix (mkArgs {
     pname = "emacs";
-    version = "30.0.92";
+    version = "30.0.93";
     variant = "mainline";
-    rev = "30.0.92";
-    hash = "sha256-V2TXLemSCIPTpg6RDChv4va7pHfVcqSMw/EWqvlRQ1o=";
+    rev = "30.0.93";
+    hash = "sha256-lcpB4lKD3tjvCn646hUyAskxWNCQwEJ0RX/ZddRBRRU=";
   });
 
   emacs28-macport = import ./make-emacs.nix (mkArgs {
