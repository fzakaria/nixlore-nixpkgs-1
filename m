From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Thu, 31 Oct 2024 19:45:35 +0000
Message-ID: <352677.r2408918680@nixpkgs.nixlore.dev>
In-Reply-To: <352677@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#pullrequestreview-2408918680
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their own [README.md](https://github.com/sopa0/hyprsome/blob/master/README.md#alternatives) says:
> ### Alternatives
> https://github.com/Duckonaut/split-monitor-workspaces leverages the plugin system, is more feature rich and seems better maintained

And [split-monitor-workspaces](https://github.com/Duckonaut/split-monitor-workspaces#special-thanks):
> [hyprsome](https://github.com/sopa0/hyprsome): An earlier project of similar nature

Sure you don't want to add the other one? ;)

How can I check version 0.1.12 is `rev = "985e1a3b03b5118c98c03983f60ea9f74775858c";`?

You missed https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See Nixpkgs Maintainers for details.
