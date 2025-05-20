From: "lorev" <lorenzopasqui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cider-2: 2.6.1 -> 3.0.2
Date: Tue, 20 May 2025 16:10:05 +0000
Message-ID: <409115.patch.c84ab5f0f13a@nixpkgs.nixlore.dev>
In-Reply-To: <409115@nixpkgs.nixlore.dev>
References: <409115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409115/commits/c84ab5f0f13a78593ec5819ae569d5ea56ab26a5
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 3a66cd3c6a3d..553e7f778896 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -7,12 +7,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider-2";
-  version = "2.6.1";
+  version = "3.0.2";
 
   src = requireFile {
     name = "cider-linux-x64.AppImage";
     url = "https://cidercollective.itch.io/cider";
-    sha256 = "0qjhsssccxiq92zs04zhi53bkaf2qwfq7ryic1w9sha59ffyxqbf";
+    sha256 = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
   };
 
   nativeBuildInputs = [ makeWrapper ];
