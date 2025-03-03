From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 23:17:09 +0000
Message-ID: <384857.rc1978373265@nixpkgs.nixlore.dev>
In-Reply-To: <384857.rc1977941333@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.rc1977941333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1978373265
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

> I do get more nit-picky when it comes to user-facing prose...

Imo that's best as a follow-up PR instead :)

> If it was a deliberate decision please disregard my feedback. I wasn't sure, as you'd used it on some lines but not others.

All good :heart:
