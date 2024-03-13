From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.filterOptions
Date: Wed, 13 Mar 2024 20:11:20 +0000
Message-ID: <295337.rc1523856086@nixpkgs.nixlore.dev>
In-Reply-To: <295337.patch.adc61bd37010@nixpkgs.nixlore.dev>
References: <295337@nixpkgs.nixlore.dev> <295337.patch.adc61bd37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295337#discussion_r1523856086
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -466,6 +467,57 @@ rec {
> [...]
> +        services.foo = mkOption { description = "foo service"; };
> +        programs.a-prog = mkOption { description = "a program"; };
> +        programs.b-prog = mkOption { description = "b program"; };
> +      }
> +    => {
> +      services.foo = mkOption { description = "foo"; };
> +      programs.a-prog = mkOption { description = "program"; };
> +    }

This can not be the result. Please test it.
