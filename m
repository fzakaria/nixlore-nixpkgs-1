From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 17:30:17 +0000
Message-ID: <393512.rc2020213250@nixpkgs.nixlore.dev>
In-Reply-To: <393512.rc2020045761@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.rc2020045761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020213250
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

In case of backporting -  I'm using these patches on mituharu's work branch, i.e. 29.4: 
`CVE-2024-53920`:
https://git.savannah.gnu.org/cgit/emacs.git/diff/?id=b5158bd191422e46273c4d9412f2bf097e2da2e0&context=3&ignorews=0&dt=0
`CVE-2025-1244`:
https://git.savannah.gnu.org/cgit/emacs.git/commit/?id=820f0793f0b46448928905552726c1f1b999062f
In particular: https://pastebin.com/LRAba8q3 and https://pastebin.com/P9ggqHCN
