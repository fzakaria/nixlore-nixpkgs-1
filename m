From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support fixed-point arguments via lib.extendMkDerivation
Date: Sat, 01 Mar 2025 21:13:20 +0000
Message-ID: <382550.c2692422623@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550#issuecomment-2692422623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you think that this could/should be backported?
> 
> The changes are backward-compatible, but it requires backporting `lib.extendMkDerivation`. We might need compelling reasons to convince the reviewers, such as how it eases backporting of other packages (which is why the `fetchFromGitHub`'s `tag` argument gets backported in #364439 and #373256).

My question was motivated by a specific backport. But I get that backporting this would require a significant effort.
It is fine not doing it.
