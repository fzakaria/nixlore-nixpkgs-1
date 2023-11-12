From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugin : Update vim plugin lsp-zero-nvim to use the repository default branch `v3.x`
Date: Sun, 12 Nov 2023 14:43:38 +0000
Message-ID: <266100.c1807148065@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100#issuecomment-1807148065
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suvash it would have been easier if you had just shared the command your ran, my guess is that you passed the args after the "update" command.
`nix run .#vimPluginsUpdater -- --proc=10 --github-token=$GITHUB_TOKEN update` run from a nixpkgs checkout works for me.
