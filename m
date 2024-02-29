From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update docs in ociTools, follow doc conventions
Date: Thu, 29 Feb 2024 15:17:49 +0000
Message-ID: <290886.rc1507754228@nixpkgs.nixlore.dev>
In-Reply-To: <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
References: <290886@nixpkgs.nixlore.dev> <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290886#discussion_r1507754228
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
> @@ -1,37 +1,104 @@
> [...]
> +
> +  :::{.note}
> +  `buildContainer` includes a minimal set of necessary filesystems to be mounted into the container, and this set can't be changed with the `mounts` attribute.
> +  :::
> +
> +  :::{.warning}
> +  As explained in [issue #290879](https://github.com/NixOS/nixpkgs/issues/290879), this attribute is currently ignored.
> +  :::

Let's move this warning up so it's the first thing people see.
