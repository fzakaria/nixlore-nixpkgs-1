From: "WrenIX" <133280015+wrenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.pop-shell: unstable-2024-03-25 -> unstable-2024-04-04
Date: Mon, 25 Mar 2024 23:11:13 +0000
Message-ID: <299042.patch.7267bc1ad3f4@nixpkgs.nixlore.dev>
In-Reply-To: <299042@nixpkgs.nixlore.dev>
References: <299042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299042/commits/7267bc1ad3f4d4bbede3a7faade64ca364fb0e27
X-GitHub-Login: wrenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 4ba917089bbd..32a5b773848a 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-pop-shell";
-  version = "unstable-2024-03-25";
+  version = "unstable-2024-04-04";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev = "fd30fe9121000064e3f29db1de02e2fbebbf98a9";
-    hash = "sha256-H9Mzj0lAA+MG9MBba+GtBLIgNAvemsKsYJZasdGFUhM=";
+    rev = "cfa0c55e84b7ce339e5ce83832f76fee17e99d51";
+    hash = "sha256-IQJtTMYCkKyjqDKoR35qsgQkvXIrGLq+qtMDOTkvy08=";
   };
 
   nativeBuildInputs = [ glib gjs typescript ];
