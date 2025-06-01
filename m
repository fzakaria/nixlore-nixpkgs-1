From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 22:10:20 +0000
Message-ID: <413001.rc2119650550@nixpkgs.nixlore.dev>
In-Reply-To: <413001.rc2119579101@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.rc2119579101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119650550
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  boost,
> +  fmt,
> +  hyperscan,
> +  opencv,
> +  tbb_2021_11,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

> I'm used to using rec

AFAIK, finalAttrs is also fairly new for some builders, so was no often reviewed point for long.

> :D I should have taken the time to do it as pretty as you did

Once you get used to the suggestion button for reviews, that really doesn't take more time than what you did. And it is much more readable indeed.
