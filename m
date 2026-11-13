From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Fri, 13 Nov 2026 10:24:31 +0000
Message-ID: <587564.c6850231537@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-6850231537
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113102431.8itBolVe61r062tZArhrOcLZrXt-UnC1SWFf06u06lQ@z>

> Also, I'm not sure about the comment from the `nixpkgs-branch-check` bot. I thought `staging-nixos` was the ideal branch for changing related to the Linux kernel.

And you're correct in this assumption. According to [mass rebuilds section in the docs](https://github.com/NixOS/nixpkgs/blob/8bc178d164e7dd72213683bf143ef79137d63f57/CONTRIBUTING.md#changes-causing-mass-rebuilds):

> Please note that changes to the Linux kernel are an exception to this rule.
> These PRs go to `staging-nixos`, see [the next section for more context](https://github.com/NixOS/nixpkgs/blob/8bc178d164e7dd72213683bf143ef79137d63f57/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests).

I think the bot's comment can be dismissed in this case.
