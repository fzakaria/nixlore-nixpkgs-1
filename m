From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: create Hyprland team
Date: Tue, 28 Jan 2025 15:02:57 +0000
Message-ID: <377573.rc1932337494@nixpkgs.nixlore.dev>
In-Reply-To: <377573.rc1932327811@nixpkgs.nixlore.dev>
References: <377573@nixpkgs.nixlore.dev> <377573.rc1932327811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377573#discussion_r1932337494
X-GitHub-Login: JohnRTitor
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

I think we are supposed to have both GitHub team, and an entry in the team-list. Like what `NixOS/gnome` has.
