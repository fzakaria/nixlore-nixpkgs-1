From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 10:05:29 +0000
Message-ID: <415640.rc2139741058@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#discussion_r2139741058
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -922,6 +922,13 @@ with lib.maintainers;
>      shortName = "NGI";
>    };
>  
> +  nixos-rebuild = {
> +    members = [ thiagokokada ];
> +    scope = "Maintain nixos-rebuild(-ng).";
> +    shortName = "nixos-rebuild";
> +    enableFeatureFreezePing = true;

> `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
    - There is limited mention capacity in a single post, so this should be reserved for critical components
      or larger ecosystems within nixpkgs.


Do you need this? I am presuming for its first release cycle it would be relevant, but after it becomes fully stable and goes into maintanence mode, it won't be relevant for a feature freeze ping.
