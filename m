From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create Android team
Date: Fri, 27 Dec 2024 18:41:36 +0000
Message-ID: <368434.rc1898665863@nixpkgs.nixlore.dev>
In-Reply-To: <368434.rc1898655319@nixpkgs.nixlore.dev>
References: <368434@nixpkgs.nixlore.dev> <368434.rc1898655319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368434#discussion_r1898665863
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -44,6 +44,19 @@ with lib.maintainers;
> [...]
>    };
>  
> +  android = {
> +    members = [
> +      numinit
> +      hadilq
> +      RossComputerGuy
> +      # adrian-gierakowski has no entry in maintainer-list.nix

@adrian-gierakowski Make a PR and link it here, follow the comments and add yourself to `maintainers/maintainers-list.nix`. I can merge it.
