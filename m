From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create Android team
Date: Fri, 27 Dec 2024 18:39:46 +0000
Message-ID: <368434.rc1898664980@nixpkgs.nixlore.dev>
In-Reply-To: <368434.rc1898655319@nixpkgs.nixlore.dev>
References: <368434@nixpkgs.nixlore.dev> <368434.rc1898655319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368434#discussion_r1898664980
X-GitHub-Login: numinit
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

You only have to add yourself to the maintainers/maintainers-list.nix - committer is a different thing and usually requires longer term work on nixpkgs (note that I don't even currently have it, though I can make a team because I'm already a maintainer). So if you add yourself as a maintainer I can add you to the team in this PR.
