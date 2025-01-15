From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 15 Jan 2025 20:38:14 +0000
Message-ID: <350645.rc1917303765@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1916935298@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1916935298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1917303765
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
> @@ -0,0 +1,97 @@
> +{
> +  stdenv,
> +  makeBinaryWrapper,
> +  removeReferencesTo,
> +  srcOnly,
> +  python3,
> +  pnpm,

Thanks! Would be painful to diagnose
