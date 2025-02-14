From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 15:37:18 +0000
Message-ID: <380691.rc1956339925@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956339925
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,213 @@
> [...]
> -                for diff in index.diff(None):
> -                    if diff.a_path == treesitter_generated_nix_path:
> -                        msg = "vimPlugins.nvim-treesitter: update grammars"
> -                        print(f"committing to nixpkgs: {msg}")
> -                        index.add([treesitter_generated_nix_path])
> -                        index.commit(msg)
> -                        return
> -                print("no updates to nvim-treesitter grammars")

here too
