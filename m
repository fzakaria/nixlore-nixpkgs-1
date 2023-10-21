From: "Einherjar" <realeinherjar@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/file-managers/yazi/default.nix
Date: Sat, 21 Oct 2023 09:26:07 +0000
Message-ID: <262500.patch.e2bedf4ece1d@nixpkgs.nixlore.dev>
In-Reply-To: <262500@nixpkgs.nixlore.dev>
References: <262500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262500/commits/e2bedf4ece1d150c5f1efb10bc90cc79f4c80b9a
X-GitHub-Login: realeinherjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/applications/file-managers/yazi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
index cf004a413221..cd0476c1e00d 100644
--- a/pkgs/applications/file-managers/yazi/default.nix
+++ b/pkgs/applications/file-managers/yazi/default.nix
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage rec {
     ''
       wrapProgram $out/bin/yazi \
          --prefix PATH : "${makeBinPath runtimePaths}"
-      installShellCompletion --cmd ${pname} \
+      installShellCompletion --cmd yazi \
         --bash ./config/completions/yazi.bash \
         --fish ./config/completions/yazi.fish \
         --zsh  ./config/completions/_yazi
