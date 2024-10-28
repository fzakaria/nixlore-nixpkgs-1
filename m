From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Mon, 28 Oct 2024 13:28:23 +0000
Message-ID: <351744.rc1819058942@nixpkgs.nixlore.dev>
In-Reply-To: <351744.rc1818200025@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.rc1818200025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1819058942
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,34 @@ to the team without an approval by at least one existing member.
> [...]
> +
> +# Guidelines for Committers
> +
> +When merging changes, care must be taken to reduce impact to the `master`
> +branch. If a commit breaks evaluation in `master` it could make it into new PR
> +branches and cause further breakage.
> +
> +One approach to avoid merging such problematic changes is to wait for successful Borg evaluation.

Oh for sure! Ofborg eval is very helpful especially because it will evaluate all the systems, no denying its usefulness. I think it would just be nice to also add a little note about `nixpkgs-review`, mainly because as it is now, its briefly mentioned in the PR template and is surrounded by all the other checkboxes that it can be easily missed. Having it documented standalone and encouraged for every new PR would be a great practice for new contributers to pick up
