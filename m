From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Mon, 09 Sep 2024 14:32:14 +0000
Message-ID: <332580.c2338289553@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2338289553
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it still has the same issue, just as bad as before

Yeah, I also tried the MRC you wrote above, and it didn't work. This is why I left this solution as a comment, and not as a PR. Though for me, it wasn't as bad as you describe, but it doesn't matter. No idea why the problem persists

> MUCH better than the sketchy bash script

Thanks to figsoda (I miss him). I found out about `linkFarm` in [some old thread](https://discourse.nixos.org/t/psa-if-you-are-on-unstable-try-out-nvim-treesitter-withallgrammars/23321/3) during debugging for #339076

---

P.S. I don't know how I spent so much time debugging treesitter grammars inside nix without ever reading `:help treesitter`...

> Parsers are searched for as `parser/{lang}.*` in any 'runtimepath' directory.
> If multiple parsers for the same language are found, the first one is used.
> (NOTE: This typically implies the priority "user config > plugins > bundled".)
