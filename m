From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs: add example type to types.attrTag for clarity
Date: Wed, 13 Nov 2024 13:58:11 +0000
Message-ID: <355427.rc1840331014@nixpkgs.nixlore.dev>
In-Reply-To: <355427.patch.00012ce20319@nixpkgs.nixlore.dev>
References: <355427@nixpkgs.nixlore.dev> <355427.patch.00012ce20319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355427#discussion_r1840331014
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -317,6 +317,24 @@ If the you're interested in can be distinguished without a label, you may simpli
> [...]
> +      };
> +    }
> +    ```
> +
> +    Can be thought of as equivalent to the following pseudotype
> +
> +    ```pseudocode
> +    { foo :: Bool } | { bar :: Int }

This is doubly confusing, because you're conflating pseudo code and some habit of more concise type notations. I'd just leave that out. The illustration of the prose should be enough to get the idea.
