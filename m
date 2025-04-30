From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 30 Apr 2025 08:13:26 +0000
Message-ID: <400934.rc2068131588@nixpkgs.nixlore.dev>
In-Reply-To: <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2068131588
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

Is it true that `nixfmt` CI job enforces this? If so, maybe it'd be worth mentioning?
