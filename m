From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Fri, 11 Oct 2024 19:18:20 +0000
Message-ID: <347959.rc1797341652@nixpkgs.nixlore.dev>
In-Reply-To: <347959.rc1797339871@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.rc1797339871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1797341652
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -950,6 +950,15 @@ with lib.maintainers;
> [...]
>    };
>  
> +  stdenv = {
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/347955
> +    members = [ ];
> +    scope = "Maintain the standard environment and its surrounding logic.";
> +    shortName = "stdenv";
> +    enableFeatureFreezePing = true;

I added it just in case 😸, we can always remove it if enough people object.
