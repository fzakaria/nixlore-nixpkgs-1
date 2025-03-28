From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nextcloud: add maintainer team, update docs about maintainership of apps
Date: Fri, 28 Mar 2025 09:19:09 +0000
Message-ID: <393069.rc2018211872@nixpkgs.nixlore.dev>
In-Reply-To: <393069.rc2012021360@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev> <393069.rc2012021360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069#discussion_r2018211872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -858,6 +858,18 @@ with lib.maintainers;
> [...]
>  
> +  nextcloud = {
> +    members = [
> +      bachp
> +      britter
> +      dotlambda
> +      ma27
> +    ];

@provokateurin I just realized you don't have a maintainer entry in `maintainers/maintainer-list.nix` yet.

Would you mind filing a PR when this is merged where you add yourself there and in this team (feel free to cc me on this). I don't want to decide for you e.g. which email is in there, whether or not you want to provide a name etc..
