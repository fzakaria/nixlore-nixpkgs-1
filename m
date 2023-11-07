From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugin : Update vim plugin lsp-zero-nvim to use the repository default branch `v3.x`
Date: Tue, 07 Nov 2023 19:42:37 +0000
Message-ID: <266100.c1799780723@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100#issuecomment-1799780723
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you now need to run `GITHUB_API_TOKEN=<your_token> nix run -f . vimPluginsUpdater`.
This will make sure that all the vim plugins (and the treesitter parsers) are up to date.

As you see, you will need to [create a GitHub token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens) with at least the `public_repo` access.
