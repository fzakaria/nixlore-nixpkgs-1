From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 05:04:26 +0000
Message-ID: <264331.rc1379595666@nixpkgs.nixlore.dev>
In-Reply-To: <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379595666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +      description = ''
> +        The store directory where the Guix service will serve to/from. Take
> +        note Guix cannot take advantage of substitutes if you set it something
> +        other than {file}`/gnu/store` since most of the cached builds are
> +        assumed to be in there.
> +
> +        ::: {.warning}
> +        This will also recompile the package with the specified option so you

```suggestion
        This will also recompile all packages because the normal cache no longer applies.
```
