From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Mon, 29 Jul 2024 10:39:25 +0000
Message-ID: <326383.rc1694994790@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694315095@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694994790
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> +# Build Support {#sec-build-support}
> +
> +## `pkgs.substitute` {#pkgs-substitute}
> +
> +`pkgs.substitute` is a wrapper around [the `substitute` function](#fun-substitute) provided by the

I 'd use one of the predefined classes to put this into a note block.

```suggestion
:::{.note}
`pkgs.substitute` is a wrapper around [the `substitute` function](#fun-substitute) provided by the
...
:::
```

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#link-reference-definitions
