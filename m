From: "PixelSergey" <PixelSergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 15:46:35 +0000
Message-ID: <342323.rc1761410494@nixpkgs.nixlore.dev>
In-Reply-To: <342323.rc1761381448@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev> <342323.rc1761381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323#discussion_r1761410494
X-GitHub-Login: PixelSergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meow/package.nix b/pkgs/by-name/me/meow/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ./Cargo.toml.patch
> +  ];
> +
> +  meta = {
> +    description = "Print ASCII cats to your terminal ";
> +    homepage = "https://github.com/PixelSergey/meow";
> +    license = lib.licenses.mit;
> +    maintainers = [ "PixelSergey <sergey.ichtchenko@gmail.com>" ];

Thanks, fixed!
