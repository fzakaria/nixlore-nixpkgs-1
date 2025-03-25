From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nextcloud: add maintainer team, update docs about maintainership of apps
Date: Tue, 25 Mar 2025 12:47:04 +0000
Message-ID: <393069.rc2012017157@nixpkgs.nixlore.dev>
In-Reply-To: <393069.patch.4714f769cdce@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev> <393069.patch.4714f769cdce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069#discussion_r2012017157
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -858,6 +858,18 @@ with lib.maintainers;
>      shortName = "Vim/Neovim";
>    };
>  
> +  nextcloud = {
> +    members = [
> +      bachp
> +      britter
> +      dotlambda

@dotlambda in my head you've been a maintainer and I just got reminded that you aren't. Given you're doing quite a lot of stuff, I figured I could add you. If that's not OK, let me know and I'll remove you again!
