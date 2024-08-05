From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 20:10:59 +0000
Message-ID: <332466.rc1704583930@nixpkgs.nixlore.dev>
In-Reply-To: <332466.patch.782c1eabe241@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev> <332466.patch.782c1eabe241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#discussion_r1704583930
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -4,36 +4,51 @@
> [...]
>  
> -  See compressDrvWeb, which is a wrapper on top of compressDrv, for broader use
> +  See also pkgs.compressDrvWeb, which is a wrapper on top of compressDrv, for broader usage
>    examples.
> +  :::
>  */
>  drv:
>  { formats, compressors, ... }:

perhaps

```suggestion
{ formats, compressors }:
```

while at it?
