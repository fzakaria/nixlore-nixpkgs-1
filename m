From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 19:22:13 +0000
Message-ID: <384857.rc1978061605@nixpkgs.nixlore.dev>
In-Reply-To: <384857.rc1977941333@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.rc1977941333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1978061605
X-GitHub-Login: MattSturgeon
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

> Meta: I don't think it's even worth pointing out such small nits, it takes up way more time for the back-and-forth of writing the review and addressing it, than the value we get out of it 😅

You're right, I wouldn't have commented if I wasn't already reviewing and wasn't clear about the (in)significance. I do get more nit-picky when it comes to user-facing prose...

> Non-meta: There's a imo a good reason for this

If it was a deliberate decision please disregard my feedback. I wasn't sure, as you'd used it on some lines but not others.
