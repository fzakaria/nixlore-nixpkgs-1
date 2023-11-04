From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: force build with go 1.20
Date: Sat, 04 Nov 2023 22:20:27 +0000
Message-ID: <265445.rc1382473477@nixpkgs.nixlore.dev>
In-Reply-To: <265445.patch.29b2557347b7@nixpkgs.nixlore.dev>
References: <265445@nixpkgs.nixlore.dev> <265445.patch.29b2557347b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265445#discussion_r1382473477
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -1,9 +1,16 @@
> +# Gomplate 3.x does not build with go > 1.20.
> +# Version 4 of gomplate (yet unreleased) should not have this issue.
> +#
> +# see https://github.com/hairyhenderson/gomplate/issues/1872
> +
>  { lib
> -, buildGoModule
> +#, buildGoModule

```suggestion
# switch back to buildGoModule once upgraded to gomplate 4: https://github.com/hairyhenderson/gomplate/issues/1872)
```

I think committing the rest of the comments is a little excessive.
