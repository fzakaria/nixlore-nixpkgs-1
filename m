From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 16:04:29 +0000
Message-ID: <278956.rc1449078476@nixpkgs.nixlore.dev>
In-Reply-To: <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449078476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
> +
> +    _Default value:_ 0.
> +
> +`contents` **DEPRECATED**
> +
> +: This attribute is deprecated, and users are encouraged to use `copyToRoot` instead.
> +
> +`buildImage` defines a few [`passthru`](#var-stdenv-passthru) attributes:

It would be good to have a cleaner separation from inputs vs "outputs", maybe a nested heading for each would work.
