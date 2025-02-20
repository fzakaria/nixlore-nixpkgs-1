From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs30: 30.0.93 -> 30.1-rc1
Date: Thu, 20 Feb 2025 11:09:36 +0000
Message-ID: <383623.patch.0582d1bfd934@nixpkgs.nixlore.dev>
In-Reply-To: <383623@nixpkgs.nixlore.dev>
References: <383623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383623/commits/0582d1bfd9348864c61bfb84d01ed861a847bd03
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://lists.gnu.org/archive/html/info-gnu-emacs/2025-02/msg00008.html

Diff: https://github.com/emacs-mirror/emacs/compare/emacs-30.0.93...emacs-30.1-rc1
---
 pkgs/applications/editors/emacs/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 374702dc1fcb..5f89461b78a9 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -146,10 +146,10 @@ in
 
   emacs30 = import ./make-emacs.nix (mkArgs {
     pname = "emacs";
-    version = "30.0.93";
+    version = "30.1-rc1";
     variant = "mainline";
-    rev = "30.0.93";
-    hash = "sha256-lcpB4lKD3tjvCn646hUyAskxWNCQwEJ0RX/ZddRBRRU=";
+    rev = "30.1-rc1";
+    hash = "sha256-eUEeSCr58uVPxTJMhRZvVSEbfrJ6n59iuYxR6LQkWJw=";
     patches = fetchpatch: [
       (builtins.path {
         name = "inhibit-lexical-cookie-warning-67916.patch";
