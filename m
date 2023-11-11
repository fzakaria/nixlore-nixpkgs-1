From: "suvash" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugin : Update vim plugin lsp-zero-nvim to use the repository default branch `v3.x`
Date: Sat, 11 Nov 2023 01:46:09 +0000
Message-ID: <266100.c1806620237@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100#issuecomment-1806620237
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GITHUB_API_TOKEN should not be necessary if you set --proc=1, also you can pass it as an argument `--github-token=gh_XXX` (mentioning it here since it appears in the help and is less magical than an env variable)

Btw @teto , I blindly tried passing in the --proc=1 and --github-token=xxxx as args to nix run, but it didn't work, so I used the env var instead. Anywhere I can look up how that's supposed to work ?
