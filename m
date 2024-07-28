From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 20:05:01 +0000
Message-ID: <326383.rc1694315698@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694315698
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
> +stdenv. It replaces strings in `src` as specified by the `substitutions` argument.
> +
> +Whereas in a build script, one might call `substitute $infile $outfile --replace-fail @foo@

I find this sentence a little unnecessary hard to grasp. 
```suggestion
In a build script the line:

`substitute $infile $outfile --replace-fail @foo@

is equivalent to:
```
