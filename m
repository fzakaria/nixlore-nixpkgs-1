From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 22:06:05 +0000
Message-ID: <400934.rc2054954479@nixpkgs.nixlore.dev>
In-Reply-To: <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054954479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> +  - For example, when adding yourself as maintainer in the same pull request,
> +    make a separate commit with the message `maintainers: add <handle>`.
> +    Add the commit before those making changes to the package or module.
> +    See [Nixpkgs Maintainers](./maintainers/README.md) for details.
> 
> -- If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> -  See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +- Later commits that undo changes from earlier commits should be combined.

I guess one exception would be commits that are meant to be reverted later ([example](https://github.com/NixOS/nixpkgs/pull/67576/commits/bc17b33471454e8bce6edf92de8030a121c15dbd)). Not sure if it makes sense to mention that case.
