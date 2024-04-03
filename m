From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: document fetchurl more completely, follow doc conventions
Date: Wed, 03 Apr 2024 09:10:56 +0000
Message-ID: <300429.rc1549308197@nixpkgs.nixlore.dev>
In-Reply-To: <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev> <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429#discussion_r1549308197
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -157,27 +157,383 @@ Here are security considerations for this scenario:
> [...]
> +`fetchurl` expects a single argument with the following attributes:
> +
> +`url` (String; _optional_)
> +: The URL to download from.
> +
> +  :::{.note}
> +  Either `url` or `urls` must be specified, but not both.
> +  :::

Another note:
```suggestion
  :::
  
All URLs of the format [specified here](https://curl.se/docs/url-syntax.html#rfc-3986-plus) are supported.
```
