From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Tue, 05 Mar 2024 00:03:26 +0000
Message-ID: <292310.rc1511958883@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510179869@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510179869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511958883
X-GitHub-Login: DanielSidhion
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

I consider the `lib.asserts` case to be simple because each function only needs a single paragraph of explanation. Usually you'll have multiple paragraphs to explain what something does, and my approach has been to directly link to examples from that text (see [this example](https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-dockerTools-streamLayeredImage)). For beginners who are looking for quick solutions, they can read the explainer and follow to the example they're more interested in, because usually the function will have enough options that a single example doesn't cover all use cases as well.
