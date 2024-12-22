From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs30: 30.0.92 -> 30.0.93
Date: Sun, 22 Dec 2024 18:13:54 +0000
Message-ID: <367418.patch.31ce39e2aa14@nixpkgs.nixlore.dev>
In-Reply-To: <367418@nixpkgs.nixlore.dev>
References: <367418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367418/commits/31ce39e2aa1464799c0a1ee72e0b2addb052bc07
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
index c1f6389b2524..dbae56f4377f 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -142,10 +142,10 @@ in
 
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
