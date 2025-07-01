From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 08:05:27 +0000
Message-ID: <421104.rc2176747555@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2176334144@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2176334144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176747555
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -502,27 +498,24 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>    Use `git rebase -i`.
>    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> 
>  - For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> 
> -- When adding yourself as maintainer in the same pull request, make a separate
> -  commit with the message `maintainers: add <handle>`.
> +- When adding yourself as maintainer, make a separate commit with the message `maintainers: add <handle>`.

I found "registering" not immediately clearer and went with:
```
- When adding yourself to `maintainer-list.nix`, make a separate commit with the message `maintainers: add <handle>`.
```
