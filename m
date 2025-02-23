From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: 30.1-rc1 -> 30.1
Date: Sun, 23 Feb 2025 18:29:33 +0000
Message-ID: <384575.patch.d52bb12badd5@nixpkgs.nixlore.dev>
In-Reply-To: <384575@nixpkgs.nixlore.dev>
References: <384575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384575/commits/d52bb12badd55e2ba857b3f2b165a0da1d8de61a
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://mail.gnu.org/archive/html/info-gnu-emacs/2025-02/msg00009.html

Diff: https://github.com/emacs-mirror/emacs/compare/emacs-30.1-rc1...emacs-30.1

Fixes (CVE-2025-1244)
Fixes (CVE-2024-53920)
---
 pkgs/applications/editors/emacs/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 5f89461b78a9..8d682c2ef7f4 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -146,10 +146,10 @@ in
 
   emacs30 = import ./make-emacs.nix (mkArgs {
     pname = "emacs";
-    version = "30.1-rc1";
+    version = "30.1";
     variant = "mainline";
-    rev = "30.1-rc1";
-    hash = "sha256-eUEeSCr58uVPxTJMhRZvVSEbfrJ6n59iuYxR6LQkWJw=";
+    rev = "30.1";
+    hash = "sha256-wBuWLuFzwB77FqAYAUuNe3CuJFutjqp0XGt5srt7jAo=";
     patches = fetchpatch: [
       (builtins.path {
         name = "inhibit-lexical-cookie-warning-67916.patch";
