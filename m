From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 18:43:25 +0000
Message-ID: <384857.rc1978003649@nixpkgs.nixlore.dev>
In-Reply-To: <384857.rc1977941333@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.rc1977941333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1978003649
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +        and `nixfmt` with your editors format-on-save feature.
> +
> +      - To check formatting in CI, run the following in a checkout of your Git repository:
> +        ```
> +        treefmt --ci
> +        ```
> +
> +      For more flexibility, you can customise this package using

Meta: I don't think it's even worth pointing out such small nits, it takes up way more time for the back-and-forth of writing the review and addressing it, than the value we get out of it :sweat_smile:

Non-meta: There's a imo a good reason for this, it's because this makes sense grammatically (complete sentence before ":"):

> For `nix fmt` to format all Nix files, add this to the `flake.nix` outputs: code.

While this doesn't:

> For `nix fmt` to format all Nix files, add this to the `flake.nix` outputs code.

Whereas with the one here, this does make sense syntactically:

> For more flexibility, you can customise this package using code.

While this doesn't (incomplete sentence before ":"):

> For more flexibility, you can customise this package using: code.
