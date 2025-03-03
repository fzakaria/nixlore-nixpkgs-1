From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: vim -> neovim
Date: Mon, 03 Mar 2025 13:14:57 +0000
Message-ID: <367471.rc1977500632@nixpkgs.nixlore.dev>
In-Reply-To: <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev> <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471#discussion_r1977500632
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

I get the distinct impression (e.g. from https://github.com/NixOS/nixpkgs/commit/ed47d92c53deeabd4e55b5099e753ee731b8251e) that `githubTeams` is not intended to replace `members`, and that `members` should still contain all members of the team.

I'm pretty confused though: it looks like the unused(?) `vim` team contained @figsoda, @softinio and @teto, the old neovim maintainers were @manveru and @rvolosatovs , but https://github.com/orgs/NixOS/teams/neovim lists @khaneliman @mrcjkb @GaetanLepage and @PerchunPak . I had expected more overlap ;) - what is the most up-to-date list?
