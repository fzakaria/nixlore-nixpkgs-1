From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: add patch removal note
Date: Sun, 06 Apr 2025 11:52:57 +0000
Message-ID: <396540.patch.06c6199a2d69@nixpkgs.nixlore.dev>
In-Reply-To: <396540@nixpkgs.nixlore.dev>
References: <396540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396540/commits/06c6199a2d69713dc532421c3b9d787082bac36d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitoxide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 2f2d6c546f88..3a3c636ba646 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -31,6 +31,8 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-q35MQGN/tvsK7gg0a/ljoVY6wedy7rwKlSakONgBIgk=";
 
   patches = [
+    # TODO: remove after next update
+    # https://github.com/GitoxideLabs/gitoxide/pull/1929
     ./fix-cargo-dependencies.patch
   ];
 
