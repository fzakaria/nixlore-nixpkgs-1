From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Fri, 23 May 2025 06:17:16 +0000
Message-ID: <400934.rc2103881245@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2068131588@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2068131588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2103881245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.
> 
> -- When adding yourself as maintainer in the same pull request, make a separate
> -  commit with the message `maintainers: add <handle>`.
> -  Add the commit before those making changes to the package or module.
> -  See [Nixpkgs Maintainers](./maintainers/README.md) for details.
> +- Check for unnecessary whitespace with `git diff --check` before committing.

> > (1) The CI job using nixfmt, (2) the CI job using editorconfig (do these CI jobs overlap?)
> 
> It's one CI job that does both.

Thanks for the info. If so, I'd enumerate these as follows: (1) The editorconfig settings, (2) CI job that runs nixfmt and editorconfig, and (3) the treefmt settings.
