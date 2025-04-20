From: "s3igo" <85787242+s3igo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghq: add fish shell completion
Date: Sun, 20 Apr 2025 04:41:07 +0000
Message-ID: <400256.patch.99c743986b5f@nixpkgs.nixlore.dev>
In-Reply-To: <400256@nixpkgs.nixlore.dev>
References: <400256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400256/commits/99c743986b5ff1f12850a9d8d8417cfb15ed39b0
X-GitHub-Login: s3igo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index 9074e46370d3..705cbfab18a5 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -32,6 +32,7 @@ buildGoModule rec {
   postInstall = ''
     installShellCompletion \
       --bash $src/misc/bash/_ghq \
+      --fish $src/misc/fish/ghq.fish \
       --zsh $src/misc/zsh/_ghq
   '';
 
