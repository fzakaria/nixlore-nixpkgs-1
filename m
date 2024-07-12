From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] completions
Date: Fri, 12 Jul 2024 05:43:24 +0000
Message-ID: <326475.patch.226ac4defa1e@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/226ac4defa1ee56dac7dc7c3f912a4809018fa6e
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inlyne/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/inlyne/default.nix b/pkgs/applications/misc/inlyne/default.nix
index 482bb42867e6..482a2d374101 100644
--- a/pkgs/applications/misc/inlyne/default.nix
+++ b/pkgs/applications/misc/inlyne/default.nix
@@ -53,9 +53,9 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     installShellCompletion --cmd inlyne \
-      --bash $out/completions/inlyne.bash \
-      --fish $out/completions/inlyne.fish \
-      --zsh $out/completions/_inlyne
+      --bash ./completions/inlyne.bash \
+      --fish ./completions/inlyne.fish \
+      --zsh ./completions/_inlyne
   '';
 
   postFixup = lib.optionalString stdenv.isLinux ''
