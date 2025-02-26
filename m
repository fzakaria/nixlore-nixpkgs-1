From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.llm-*: add tests
Date: Wed, 26 Feb 2025 02:29:08 +0000
Message-ID: <385116.c2683738389@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116#issuecomment-2683738389
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good idea? Or not really necessary?

I don't know that it'll make a big difference either way. If you look at other packages that make use of a plugin architecture:
- [helm](https://github.com/NixOS/nixpkgs/blob/fe8bb90c7627ff8bdf497307a4186be94c86cca3/pkgs/applications/networking/cluster/helm/default.nix#L67)
- [caddy](https://github.com/NixOS/nixpkgs/blob/05431be3ace8a95e96e469c2115a80bf37302116/pkgs/by-name/ca/caddy/package.nix#L74)

They don't really test if the plugins work, but they're also different types of packages. Either way, I'm fine with it.

> Also, what's the best approach for submitting this contribution? Should I make individual PRs for each package or combine them into a single one?

You mean testing to see if the plugins for `llm` are available? If you want to do this, it's fine to put them all in a single PR.
