From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.8.9 -> 1.9.0
Date: Fri, 21 Jun 2024 16:08:10 +0000
Message-ID: <321526.c2183037324@nixpkgs.nixlore.dev>
In-Reply-To: <321526@nixpkgs.nixlore.dev>
References: <321526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321526#issuecomment-2183037324
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works On My Machine™️

I don't know off of the top of my head a good way to properly flake run an expression, so I just have it locally and did 
`nix run --impure --expr "(import /nix/nixpkgs { config.allowUnfree = true; }).discord.override { withVencord = true; }"`

Impure might be unnecessary, can't remember.
