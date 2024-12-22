From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geary: Remove outdated comment
Date: Sun, 22 Dec 2024 00:21:11 +0000
Message-ID: <367247.patch.6c4929088753@nixpkgs.nixlore.dev>
In-Reply-To: <367247@nixpkgs.nixlore.dev>
References: <367247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367247/commits/6c49290887538beecf999293cf972fc4798cfdf9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://gitlab.gnome.org/GNOME/geary/-/commit/adca034818ba2ed8b31e1bc7ae2fcbae1264724b,
we removed the mentioned patching in df76d94d4af0ffe46af3d307e80fbbd2d0a89d2b
but forgot to drop the comment since it was not attached to the removed block.
---
 pkgs/by-name/ge/geary/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index 1ebfe224a606..40921cc3dafb 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -111,8 +111,6 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  # NOTE: Remove `build-auxyaml_to_json.py` when no longer needed, see:
-  # https://gitlab.gnome.org/GNOME/geary/commit/f7f72143e0f00ca5e0e6a798691805c53976ae31#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa
   postPatch = ''
     chmod +x build-aux/git_version.py
 
