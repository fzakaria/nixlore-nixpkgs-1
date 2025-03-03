From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] emacs: 30.1-rc1 -> 30.1
Date: Mon, 03 Mar 2025 09:18:49 +0000
Message-ID: <386652.patch.ce470d3483e3@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/ce470d3483e3d604109a6a13c8a5064d029fdd5d
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://mail.gnu.org/archive/html/info-gnu-emacs/2025-02/msg00009.html

Diff: https://github.com/emacs-mirror/emacs/compare/emacs-30.1-rc1...emacs-30.1

Fixes (CVE-2025-1244)
Fixes (CVE-2024-53920)

(cherry picked from commit d52bb12badd55e2ba857b3f2b165a0da1d8de61a)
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
