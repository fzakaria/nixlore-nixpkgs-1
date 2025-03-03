From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: vim -> neovim
Date: Mon, 03 Mar 2025 13:17:09 +0000
Message-ID: <367471.rc1977503499@nixpkgs.nixlore.dev>
In-Reply-To: <367471.rc1977500632@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev> <367471.rc1977500632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471#discussion_r1977503499
X-GitHub-Login: GaetanLepage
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

> I get the distinct impression (e.g. from [ed47d92](https://github.com/NixOS/nixpkgs/commit/ed47d92c53deeabd4e55b5099e753ee731b8251e)) that `githubTeams` is not intended to replace `members`, and that `members` should still contain all members of the team.

Ok thanks, so it was a good decision to re-fill this list then.



> I'm pretty confused though: it looks like the unused(?) `vim` team contained @figsoda, @softinio and @teto, the old neovim maintainers were @manveru and @rvolosatovs , but https://github.com/orgs/NixOS/teams/neovim lists @khaneliman @mrcjkb @GaetanLepage and @PerchunPak . I had expected more overlap ;) - what is the most up-to-date list?

The most up-to-date one is the latter. Actually, we should probably completely deprecate the vim team and have a unique (neo)vim team.
