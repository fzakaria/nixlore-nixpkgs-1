From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: vim -> neovim
Date: Mon, 03 Mar 2025 13:20:34 +0000
Message-ID: <367471.rc1977507910@nixpkgs.nixlore.dev>
In-Reply-To: <367471.rc1977500632@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev> <367471.rc1977500632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471#discussion_r1977507910
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -803,6 +803,13 @@ with lib.maintainers;
>      enableFeatureFreezePing = true;
>    };
>  
> +  neovim = {
> +    members = [ ];
> +    githubTeams = [ "neovim" ];

ah I had missed #385792, sorry about the noise
