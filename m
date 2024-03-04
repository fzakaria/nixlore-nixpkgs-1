From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 18:24:38 +0000
Message-ID: <292310.rc1511586028@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510179869@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510179869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511586028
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

This is why i considered starting with examples because it lowers the entry barrier:
> Beginners or developers looking for quick solutions tend to prefer examples upfront. It helps them understand how the function works in a real-world scenario and can be particularly useful for those who learn by doing.

https://noogle.dev/f/lib/assertOneOf 

Maybe we could start a survey on this :)
