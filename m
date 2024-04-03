From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: document fetchurl more completely, follow doc conventions
Date: Wed, 03 Apr 2024 09:02:27 +0000
Message-ID: <300429.rc1549296118@nixpkgs.nixlore.dev>
In-Reply-To: <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev> <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429#discussion_r1549296118
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -157,27 +157,383 @@ Here are security considerations for this scenario:
> [...]
> +Hello, world!
> +```
> +
> +Note that the `hash` specified in the package is different than the hash specified in [](#ex-fetchers-fetchurl-nixpkgs-version), because the contents of the output have changed (even though the actual file that was downloaded is the same).
> +See [](#chap-pkgs-fetchers-caveats) for more details on how to work with the `hash` attribute when the output changes.
> +:::
> +
> +## `fetchzip` {#sec-pkgs-fetchers-fetchzip}

`fetchzip` is rather bad structured and not explaining if it has the same interface as `fetchurl.

Would be nice to have the same structure and references to fetchurl if there are overlaps / shared interfaces. This would allow `fetchzip` to be viewed as a granular page. (i.e. if we manage to split pages anytime soon)
