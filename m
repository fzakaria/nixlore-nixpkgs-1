From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: create Hyprland team
Date: Tue, 28 Jan 2025 15:00:32 +0000
Message-ID: <377573.rc1932333372@nixpkgs.nixlore.dev>
In-Reply-To: <377573.rc1932327811@nixpkgs.nixlore.dev>
References: <377573@nixpkgs.nixlore.dev> <377573.rc1932327811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377573#discussion_r1932333372
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -521,6 +521,19 @@ with lib.maintainers;
> [...]
> +  hyprland = {
> +    members = [
> +      donovanglover
> +      fufexan
> +      johnrtitor
> +      khaneliman
> +    ];
> +    githubTeams = [ "hyprland" ];

My reason for asking is because this member list becomes tech debt if we do. We did something similar in https://github.com/NixOS/nixpkgs/commit/0800968c8006d4e962b8d2ac09cb3a7ae0b61d95 to maintain the core team in github teams and members can be used for other users
