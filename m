From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Thu, 01 May 2025 20:07:07 +0000
Message-ID: <402998.c2845654849@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2845654849
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, we ended up deciding against reverting the treewide, and instead we'll just wrap `meta.maintainers` to include team members defined in `meta.teams`. I'd recommend that the maintainers of `neovim-unwrapped` inherit `teams` instead of `maintainers` as soon as possible, as that hack will be removed at some point in the future.

cc @NixOS/neovim
