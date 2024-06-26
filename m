From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Wed, 26 Jun 2024 20:16:14 +0000
Message-ID: <316862.rc1655464291@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1655464291
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> +    # Inputs
> +
> +    Structured attribute set
> +    : Attribute set containing none or some of the following attributes.
> +
> +      `default`
> +      : Optional default value used when no definition is given in the configuration.
> +

```suggestion
      `default`
      : Optional default value used when no definition is given in the configuration.
      
        _Default:_ None, when the option is evaluated an error is thrown.


```
