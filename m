From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugin : Update vim plugin lsp-zero-nvim to use the repository default branch `v3.x`
Date: Tue, 07 Nov 2023 20:07:48 +0000
Message-ID: <266100.c1799838560@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100#issuecomment-1799838560
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GITHUB_API_TOKEN should not be necessary if you set --proc=1, also you can pass it as an argument `--github-token=gh_XXX` (mentioning it here since it appears in the help and is less magical than an env variable)

> (NOTE: Is there even a way to run the update for a single package? That would be very useful)

@ambroisie this is the dream. Not implemented yet sadly and not trivial IMO.
