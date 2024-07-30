From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Tue, 30 Jul 2024 22:42:05 +0000
Message-ID: <287852.c2259324438@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#issuecomment-2259324438
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It marks them both as unused, while they are use to construct the default parameter value in the following function definition.
> 
> See #331085 and similar discussion in #330589. TL.DR it may not work as you wish.

If you are talking about the pattern in this [example] may not work, then that example is **also** not relevant here, in a **different way** it is not relevant in https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254523553.  The "unused" parameters `factor-lang` and `factor-no-gui`, detected by `nixf-tidy`, do not have default values and they are always passed in by `callPackage`.

If what you are talking about is not that [example], then I would like to know what it is since that [example] seems to be the only confusing thing that you provide.

> I kindly suggest do not write code confusing the CI, if you do so, likely your code also confuses homo sapiens.

An honest question: do you think the usage of `factor-lang` and `factor-no-gui` here is confusing to you, as a human being instead of a tool, and why?

[example]: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254520334
