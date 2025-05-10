From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Sat, 10 May 2025 06:17:49 +0000
Message-ID: <402539.rc2082920297@nixpkgs.nixlore.dev>
In-Reply-To: <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev> <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#discussion_r2082920297
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  mcat-unwrapped,
> +  useChromium ? false,
> +  useFfmpeg ? false,
> +}:
> +
> +runCommand mcat-unwrapped.name
> +  {
> +    inherit (mcat-unwrapped) pname version meta;

name and pname should not extends from `mcat-unwrapped`, it should be defined as `mcat`
