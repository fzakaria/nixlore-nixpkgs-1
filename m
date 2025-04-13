From: "Luna Perego" <husky@husky.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.guillotine: 25 -> 26
Date: Sun, 13 Apr 2025 16:05:09 +0000
Message-ID: <398399.patch.b40764fbd26a@nixpkgs.nixlore.dev>
In-Reply-To: <398399@nixpkgs.nixlore.dev>
References: <398399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398399/commits/b40764fbd26aa6f36649e581b8493ca0bc5ce63d
X-GitHub-Login: huskyistaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/guillotine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
index 29a7976c45a5..7bd984dbb0e6 100644
--- a/pkgs/desktops/gnome/extensions/guillotine/default.nix
+++ b/pkgs/desktops/gnome/extensions/guillotine/default.nix
@@ -9,13 +9,13 @@
 # https://gitlab.com/ente76/guillotine/-/issues/17
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-guillotine";
-  version = "25";
+  version = "26";
 
   src = fetchFromGitLab {
     owner = "ente76";
     repo = "guillotine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HEk1owolLIea4kymoVVeviZ1Ms0kSuHWUda+u+uIh0A=";
+    hash = "sha256-6RuHargk7sq6oUKj+aGPFp3t0LJCpj6RwLhNzAM5wVA=";
   };
 
   nativeBuildInputs = [ glib ];
