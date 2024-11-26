From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Tue, 26 Nov 2024 09:29:29 +0000
Message-ID: <353578.rc1858123755@nixpkgs.nixlore.dev>
In-Reply-To: <353578.rc1857777037@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.rc1857777037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1858123755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -4,7 +4,55 @@
> [...]
> +
> +
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [x] ...
> +
> +<!--
> +Invite other users of the component(s) you changed to review your PR by [@-mentioning](https://github.blog/news-insights/mention-somebody-they-re-notified/) them or requesting a review if they're part of the NixOS Github org.

Since there is no simple standard method of retrieving the maintainers for any given package and the record is often not representative of who actually maintains the package, we should recommend reading the source and git log instead.
