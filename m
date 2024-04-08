From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: document prefixKey more precisely
Date: Mon, 08 Apr 2024 12:06:57 +0000
Message-ID: <302535.rc1555708562@nixpkgs.nixlore.dev>
In-Reply-To: <302535.patch.7b2fede7ae54@nixpkgs.nixlore.dev>
References: <302535@nixpkgs.nixlore.dev> <302535.patch.7b2fede7ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302535#discussion_r1555708562
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -797,15 +797,15 @@ A shell array containing additional arguments passed to the configure script. Yo
> [...]
>  ##### `prefix` {#var-stdenv-prefix}
>  
>  The prefix under which the package must be installed, passed via the `--prefix` option to the configure script. It defaults to `$out`.
>  
>  ##### `prefixKey` {#var-stdenv-prefixKey}
>  
> -The key to use when specifying the prefix. By default, this is set to `--prefix=` as that is used by the majority of packages.
> +The key to use when specifying the prefix. By default, this is set to `--prefix=` as that is used by the majority of packages. Other packages may need `--prefix ` (with a trailing space) or `PREFIX=`.

```suggestion
The key to use when specifying the installation [`prefix`](#var-stdenv-prefix). By default, this is set to `--prefix=` as that is used by the majority of packages. Other packages may need `--prefix ` (with a trailing space) or `PREFIX=`.
```
