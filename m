From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Tue, 17 Jun 2025 21:47:07 +0000
Message-ID: <412746.rc2153225028@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2153225028
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -164,9 +164,50 @@ in
> [...]
> +
> +      Arguments that will be passed to the function, overriding or extending attributes of `pkgs`.
> +
> +    # Examples
> +
> +    Define a function that uses attributes from `pkgs`
> +
> +    :::{.example}

I think the closing ':::' are mssing, this wouldnt render in markdown
