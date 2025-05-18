From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:37:02 +0000
Message-ID: <405955.rc2094511940@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094511940
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
> @@ -145,11 +143,8 @@ def update(self, args):
>                  "--print-out-paths",
>              ]
>              log.debug("Running command: %s", " ".join(cmd))
> -            nvim_treesitter_dir = subprocess.check_output(
> -                cmd, text=True, timeout=90
> -            ).strip()

Please remove other code that is now unused (lines 137 to 146) due to removing this obscure step
