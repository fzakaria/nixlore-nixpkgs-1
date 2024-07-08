From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 11:28:03 +0000
Message-ID: <325128.c2213759845@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2213759845
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, there is no such thing as exclusive ownership in nixpkgs; this is a collaborative project. What being a maintainer entails is that you are making yourself available to fix issues with the package, handle updates, approve PRs, etc. and that you ideally use the package and have some knowledge of whether any change will improve a package or cause a problem with it.
> 
> This does _not_ preclude making changes to packages you are not a maintainer for; many of our contributions come from non-maintainers.

It was never about exclusive ownership. I'm arguing for respecting each other's responsibilities and _following the rules, guidelines, and plans we've agreed on_. These are both crucial parts of a collaborative project. I'm just accepting there's nuance around ignoring the plan for the things you're actively responsible for.

Misconstruing my sentiment to imply anything else is - how should I say this - Totally uncool.

> Basically, every time I edit a Nix file in a PR, it should be totally valid and following the current best practices at the end of the PR.

My own ethos is:
Fix problems, keep the local style, make it easy to accept. _As if they wrote it_.
Be non-controversial
