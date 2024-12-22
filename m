From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: vim -> neovim
Date: Sun, 22 Dec 2024 21:42:35 +0000
Message-ID: <367471.rc1895067106@nixpkgs.nixlore.dev>
In-Reply-To: <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev> <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471#discussion_r1895067106
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -1091,9 +1091,10 @@ with lib.maintainers;
> [...]
> -      figsoda
> -      softinio
> -      teto
> +      GaetanLepage
> +      khaneliman
> +      mrcjkb
> +      perchun
>      ];

We can specify `githubTeams = [ "neovim" ];` instead of listing all members by hand



https://github.com/NixOS/nixpkgs/blob/a3e92c317832e85291a3eb4006dbd1c9f757ea74/maintainers/team-list.nix#L682-L687
