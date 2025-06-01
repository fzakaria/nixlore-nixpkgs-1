From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 22:16:32 +0000
Message-ID: <413001.rc2119656603@nixpkgs.nixlore.dev>
In-Reply-To: <413001.rc2119579101@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.rc2119579101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119656603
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

> doesnt work for all types of mkDerivation

Yes, that's also true. I think this is why this is still not linted in CI. But I tend to review it, when I also find other points as it is a positive thing to have. If it is the only thing, I either don't mention it or do it just as a nit.
`rec` is not no longer functioning after all.
