From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 18:21:32 +0000
Message-ID: <292310.rc1511582819@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510179869@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510179869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511582819
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +  /**
> +    Throw if pred is false, else return pred.
> +    Intended to be used to augment asserts with helpful error messages.
>  
> -     Example:
> -       assertMsg false "nope"
> -       stderr> error: nope
> +    # Example

Changed. Though it feels kind of strange to me now.
I guess this is a tradeoff, either having concrete usage examples first, or starting abstract with: `type` and `inputs`.
