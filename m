From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: pin to stable release
Date: Fri, 26 Jan 2024 23:43:34 +0000
Message-ID: <283190.c1912834445@nixpkgs.nixlore.dev>
In-Reply-To: <283190@nixpkgs.nixlore.dev>
References: <283190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283190#issuecomment-1912834445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvim-treesitter does not follow a release schedule _at all_. We only tend to tag commits _before_ breaking changes to allow people to adjust to them in their own time. In particular, the actual tags have **zero relation** with Neovim versions!

Thank you for this very helpful clarification !
@teto @figsoda it looks like we are better at keeping following the main branch (and thus closing this PR), right ?
