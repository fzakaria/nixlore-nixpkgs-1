From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Mon, 28 Sep 2026 07:09:07 +0000
Message-ID: <390619.rc4119443663@nixpkgs.nixlore.dev>
In-Reply-To: <390619.rc4115741965@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.rc4115741965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r4119443663
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tlsrouter.nix b/nixos/modules/services/networking/tlsrouter.nix
> @@ -0,0 +1,105 @@
> [...]
> +            type = types.nonEmptyStr;
> +            description = "Backend address";
> +            example = "localhost:1234";
> +          };
> +        }
> +      );
> +      description = "TLSRouter requires a configuration that tells it what backend to use for a given hostname";
> +      example = {

what do you suggest to handle that?
