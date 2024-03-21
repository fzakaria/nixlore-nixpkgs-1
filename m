From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Thu, 21 Mar 2024 18:07:56 +0000
Message-ID: <297476.rc1534404458@nixpkgs.nixlore.dev>
In-Reply-To: <297476.rc1533786624@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.rc1533786624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1534404458
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Interactive JSON filter using jq";
> +    mainProgram = "jnv";
> +    homepage = "https://github.com/ynqa/jnv";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ nealfennimore ];
> +    platforms = platforms.unix;

I will remove it then thanks
