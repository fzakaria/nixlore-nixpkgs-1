From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unison: 2.53.5 -> 2.53.7
Date: Thu, 14 Nov 2024 19:11:54 +0000
Message-ID: <354120.rc1842763965@nixpkgs.nixlore.dev>
In-Reply-To: <354120.patch.f9fdde592d1d@nixpkgs.nixlore.dev>
References: <354120@nixpkgs.nixlore.dev> <354120.patch.f9fdde592d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354120#discussion_r1842763965
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
> @@ -52,12 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://www.cis.upenn.edu/~bcpierce/unison/";
>      description = "Bidirectional file synchronizer";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ nevivurn ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ nevivurn ];
> +    platforms = lib.platforms.unix;

Can you split these changes into a separate commit.
