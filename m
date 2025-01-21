From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Tue, 21 Jan 2025 11:18:01 +0000
Message-ID: <375423.c2604441150@nixpkgs.nixlore.dev>
In-Reply-To: <375423@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#issuecomment-2604441150
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did, twice, on the original PR. Both times it was ignored

Sometimes it's easier to have these discussions on dedicated issues/PRs (like this one). My interpretation of [this thread](https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1919429599) wasn't that it was ignored, but rather that discussion was postponed until after that PR was done.

> Now considering that, and the fact that umu-launcher can only launch Windows games, we get that we wouldn't normally need extra packages in the FHS env.

Makes sense, sure.

> _If_ for some reason we do anyway,

However, from a pragmatic perspective, if we occasionally need extra packages _anyway_, why not make it easier for users to specify them?

I don't see any downsides to having the code, even if it is only occasionally useful.

> then that can be added as a `withSomething` option (this makes sense for the nvidia dxvk thing)

Sure, if there's well known common work-arounds they could be added as `withSomething` or `enableSomething` options. I don't see that as being mutually exclusive.
