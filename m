From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] miniforge: added default.nix
Date: Thu, 26 Dec 2024 18:58:08 +0000
Message-ID: <368381.rc1898065836@nixpkgs.nixlore.dev>
In-Reply-To: <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev> <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381#discussion_r1898065836
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A conda-forge distribution with mamba 1.5.11";
> +    homepage = "https://github.com/conda-forge/miniforge";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers;
> +      [ ];

Can you add yourself to the maintainer list?
