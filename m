From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 15:58:15 +0000
Message-ID: <342323.rc1761427876@nixpkgs.nixlore.dev>
In-Reply-To: <342323.patch.bfdf2d54fc10@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev> <342323.patch.bfdf2d54fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323#discussion_r1761427876
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meow/package.nix b/pkgs/by-name/me/meow/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ./Cargo.toml.patch
> +  ];
> +
> +  meta = {
> +    description = "Print ASCII cats to your terminal";
> +    homepage = "https://github.com/PixelSergey/meow";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pixelsergey ];

missing `mainProgram`
