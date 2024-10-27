From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Sun, 27 Oct 2024 22:49:25 +0000
Message-ID: <351744.rc1818200025@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1818200025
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

Maybe we should directly encourage the usage of `nixpkgs-review` here too? Ofborg can take a long while to get around to an evaluation, even more so if the derivation is for darwin. Encouraging a self-test would be great, plus it lets contributers know that there are other things they can do besides wait for Ofborg.
