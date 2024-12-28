From: "diredocks" <26994007+diredocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fzf-tab-zsh: add autoconf
Date: Sat, 28 Dec 2024 06:47:39 +0000
Message-ID: <368738.patch.ea15e6b91708@nixpkgs.nixlore.dev>
In-Reply-To: <368738@nixpkgs.nixlore.dev>
References: <368738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368738/commits/ea15e6b9170860e312dbacd05bd257ec7b4c51f8
X-GitHub-Login: diredocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-fzf-tab/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zs/zsh-fzf-tab/package.nix b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
index 324b74e80063..5822953a30a2 100644
--- a/pkgs/by-name/zs/zsh-fzf-tab/package.nix
+++ b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   zsh,
   ncurses,
+  autoconf,
   nix-update-script,
 }:
 
